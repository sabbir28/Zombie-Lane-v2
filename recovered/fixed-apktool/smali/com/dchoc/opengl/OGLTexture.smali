.class public Lcom/dchoc/opengl/OGLTexture;
.super Ljava/lang/Object;


# static fields
.field public static final COLOR_DEPTH_4444:I = 0x2

.field public static final COLOR_DEPTH_5551:I = 0x1

.field public static final COLOR_DEPTH_565:I = 0x3

.field public static final COLOR_DEPTH_8888:I

.field private static final TEST_SIMULATE_LONG_LOADING_TIME:Z

.field private static final TEST_SIMULATE_LONG_UNLOADING_TIME:Z

.field private static smPreAllocatedBufferSize:I

.field private static smPreAllocatedByteBuffer:Ljava/nio/ByteBuffer;

.field private static smTextureNameBuffer:Ljava/nio/IntBuffer;

.field private static smTotalSystemMemory:J

.field private static smUnloadTextureNameBuffer:Ljava/nio/IntBuffer;

.field private static smUsePreAllocatedBuffer:Z


# instance fields
.field private mColorDepth:I

.field private mFilePath:Ljava/lang/String;

.field private mFilename:Ljava/lang/String;

.field private mHeight:I

.field private mID:I

.field private mUseRootDirectory:Z

.field private mWidth:I


# direct methods
.method static constructor <clinit>()V
    .locals 4

    const/4 v3, 0x0

    const/4 v2, 0x0

    sput v3, Lcom/dchoc/opengl/OGLTexture;->smPreAllocatedBufferSize:I

    const-wide/16 v0, 0x0

    sput-wide v0, Lcom/dchoc/opengl/OGLTexture;->smTotalSystemMemory:J

    sput-boolean v3, Lcom/dchoc/opengl/OGLTexture;->smUsePreAllocatedBuffer:Z

    sput-object v2, Lcom/dchoc/opengl/OGLTexture;->smPreAllocatedByteBuffer:Ljava/nio/ByteBuffer;

    sput-object v2, Lcom/dchoc/opengl/OGLTexture;->smTextureNameBuffer:Ljava/nio/IntBuffer;

    sput-object v2, Lcom/dchoc/opengl/OGLTexture;->smUnloadTextureNameBuffer:Ljava/nio/IntBuffer;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;I)V
    .locals 5

    const/4 v4, 0x2

    const/4 v0, 0x0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v1, Ljava/lang/String;

    const-string v2, ""

    invoke-direct {v1, v2}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    iput-object v1, p0, Lcom/dchoc/opengl/OGLTexture;->mFilePath:Ljava/lang/String;

    iput-boolean v0, p0, Lcom/dchoc/opengl/OGLTexture;->mUseRootDirectory:Z

    iput-object p1, p0, Lcom/dchoc/opengl/OGLTexture;->mFilename:Ljava/lang/String;

    iput p2, p0, Lcom/dchoc/opengl/OGLTexture;->mColorDepth:I

    iget-object v1, p0, Lcom/dchoc/opengl/OGLTexture;->mFilename:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v2, 0x2f

    if-eq v1, v2, :cond_0

    iget-object v1, p0, Lcom/dchoc/opengl/OGLTexture;->mFilename:Ljava/lang/String;

    const-string v2, "flat--"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    :cond_0
    const/4 v0, 0x1

    :cond_1
    iput-boolean v0, p0, Lcom/dchoc/opengl/OGLTexture;->mUseRootDirectory:Z

    :try_start_0
    iget-boolean v0, p0, Lcom/dchoc/opengl/OGLTexture;->mUseRootDirectory:Z

    if-eqz v0, :cond_4

    new-instance v0, Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/dchoc/opengl/OGLTexture;->mFilename:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ".png"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/dchoc/opengl/OGLTexture;->mFilePath:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    iput v4, p0, Lcom/dchoc/opengl/OGLTexture;->mWidth:I

    iput v4, p0, Lcom/dchoc/opengl/OGLTexture;->mHeight:I

    const/4 v0, -0x1

    iput v0, p0, Lcom/dchoc/opengl/OGLTexture;->mID:I

    sget-wide v0, Lcom/dchoc/opengl/OGLTexture;->smTotalSystemMemory:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_2

    invoke-static {}, Lcom/dchoc/opengl/OGLTexture;->calculateBufferSize()V

    :cond_2
    sget-boolean v0, Lcom/dchoc/opengl/OGLTexture;->smUsePreAllocatedBuffer:Z

    if-eqz v0, :cond_3

    sget-object v0, Lcom/dchoc/opengl/OGLTexture;->smPreAllocatedByteBuffer:Ljava/nio/ByteBuffer;

    if-nez v0, :cond_3

    sget v0, Lcom/dchoc/opengl/OGLTexture;->smPreAllocatedBufferSize:I

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    sput-object v0, Lcom/dchoc/opengl/OGLTexture;->smPreAllocatedByteBuffer:Ljava/nio/ByteBuffer;

    :cond_3
    return-void

    :cond_4
    :try_start_1
    new-instance v0, Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "/assets/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/dchoc/opengl/OGLTexture;->mFilename:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ".png"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/dchoc/opengl/OGLTexture;->mFilePath:Ljava/lang/String;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "OGLTexture.load() - error "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    goto :goto_0
.end method

.method public static calculateBufferSize()V
    .locals 6

    const/4 v0, 0x1

    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Runtime;->totalMemory()J

    move-result-wide v1

    sput-wide v1, Lcom/dchoc/opengl/OGLTexture;->smTotalSystemMemory:J

    const/high16 v1, 0x100000

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v2

    sput-boolean v0, Lcom/dchoc/opengl/OGLTexture;->smUsePreAllocatedBuffer:Z

    sget-boolean v3, Lcom/dchoc/opengl/OGLTexture;->smUsePreAllocatedBuffer:Z

    if-eqz v3, :cond_2

    const/16 v3, 0x1f4

    if-le v2, v3, :cond_3

    :goto_0
    sget-wide v2, Lcom/dchoc/opengl/OGLTexture;->smTotalSystemMemory:J

    const-wide/32 v4, 0x800000

    cmp-long v2, v2, v4

    if-ltz v2, :cond_0

    if-eqz v0, :cond_0

    const/high16 v1, 0x200000

    :cond_0
    sget-wide v2, Lcom/dchoc/opengl/OGLTexture;->smTotalSystemMemory:J

    const-wide/32 v4, 0x1000000

    cmp-long v2, v2, v4

    if-ltz v2, :cond_1

    if-eqz v0, :cond_1

    const/high16 v1, 0x400000

    :cond_1
    sput v1, Lcom/dchoc/opengl/OGLTexture;->smPreAllocatedBufferSize:I

    :cond_2
    return-void

    :cond_3
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private static createTextureID(Ljavax/microedition/khronos/opengles/GL11;)I
    .locals 2

    const/4 v1, 0x1

    sget-object v0, Lcom/dchoc/opengl/OGLTexture;->smTextureNameBuffer:Ljava/nio/IntBuffer;

    if-nez v0, :cond_0

    invoke-static {v1}, Lcom/dchoc/opengl/BufferUtils;->createIntBuffer(I)Ljava/nio/IntBuffer;

    move-result-object v0

    sput-object v0, Lcom/dchoc/opengl/OGLTexture;->smTextureNameBuffer:Ljava/nio/IntBuffer;

    :cond_0
    sget-object v0, Lcom/dchoc/opengl/OGLTexture;->smTextureNameBuffer:Ljava/nio/IntBuffer;

    invoke-interface {p0, v1, v0}, Ljavax/microedition/khronos/opengles/GL11;->glGenTextures(ILjava/nio/IntBuffer;)V

    sget-object v0, Lcom/dchoc/opengl/OGLTexture;->smTextureNameBuffer:Ljava/nio/IntBuffer;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/nio/IntBuffer;->get(I)I

    move-result v0

    return v0
.end method


# virtual methods
.method public getColorDepth()I
    .locals 1

    iget v0, p0, Lcom/dchoc/opengl/OGLTexture;->mColorDepth:I

    return v0
.end method

.method public getFilename()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/opengl/OGLTexture;->mFilename:Ljava/lang/String;

    return-object v0
.end method

.method public getHeight()I
    .locals 1

    iget v0, p0, Lcom/dchoc/opengl/OGLTexture;->mHeight:I

    return v0
.end method

.method public getID()I
    .locals 1

    iget v0, p0, Lcom/dchoc/opengl/OGLTexture;->mID:I

    return v0
.end method

.method public getWidth()I
    .locals 1

    iget v0, p0, Lcom/dchoc/opengl/OGLTexture;->mWidth:I

    return v0
.end method

.method public load(Ljavax/microedition/khronos/opengles/GL11;)V
    .locals 12

    const v5, 0x812f

    const/16 v4, 0x2601

    const/4 v2, 0x0

    const/4 v1, 0x1

    const/16 v3, 0xde1

    const v0, 0x84c0

    invoke-interface {p1, v0}, Ljavax/microedition/khronos/opengles/GL11;->glActiveTexture(I)V

    invoke-interface {p1, v3}, Ljavax/microedition/khronos/opengles/GL11;->glEnable(I)V

    invoke-static {p1}, Lcom/dchoc/opengl/OGLTexture;->createTextureID(Ljavax/microedition/khronos/opengles/GL11;)I

    move-result v11

    invoke-interface {p1, v3, v11}, Ljavax/microedition/khronos/opengles/GL11;->glBindTexture(II)V

    const/16 v0, 0x2801

    invoke-interface {p1, v3, v0, v4}, Ljavax/microedition/khronos/opengles/GL11;->glTexParameteri(III)V

    const/16 v0, 0x2800

    invoke-interface {p1, v3, v0, v4}, Ljavax/microedition/khronos/opengles/GL11;->glTexParameteri(III)V

    const/16 v0, 0x2802

    invoke-interface {p1, v3, v0, v5}, Ljavax/microedition/khronos/opengles/GL11;->glTexParameteri(III)V

    const/16 v0, 0x2803

    invoke-interface {p1, v3, v0, v5}, Ljavax/microedition/khronos/opengles/GL11;->glTexParameteri(III)V

    const/4 v3, 0x0

    :try_start_0
    iget-boolean v0, p0, Lcom/dchoc/opengl/OGLTexture;->mUseRootDirectory:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/opengl/OGLTexture;->mFilePath:Ljava/lang/String;

    invoke-static {v0}, Lcom/dchoc/iphonewrappers/FileWrapper;->loadFile(Ljava/lang/String;)Ljava/io/FileInputStream;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v0

    :goto_0
    move-object v10, v0

    :goto_1
    if-nez v10, :cond_1

    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "OGLTexture.load() - unable to load "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/dchoc/opengl/OGLTexture;->mFilePath:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    :goto_2
    return-void

    :cond_0
    :try_start_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    iget-object v4, p0, Lcom/dchoc/opengl/OGLTexture;->mFilePath:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/Class;->getResourceAsStream(Ljava/lang/String;)Ljava/io/InputStream;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    move-result-object v0

    goto :goto_0

    :catch_0
    move-exception v0

    sget-object v4, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "OGLTexture.load() - error "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    move-object v10, v3

    goto :goto_1

    :cond_1
    invoke-static {v10}, Lcom/dchoc/opengl/PNGDecoder;->setup(Ljava/io/InputStream;)V

    invoke-static {}, Lcom/dchoc/opengl/PNGDecoder;->getWidth()I

    move-result v0

    iput v0, p0, Lcom/dchoc/opengl/OGLTexture;->mWidth:I

    invoke-static {}, Lcom/dchoc/opengl/PNGDecoder;->getHeight()I

    move-result v0

    iput v0, p0, Lcom/dchoc/opengl/OGLTexture;->mHeight:I

    const/16 v3, 0x1908

    const/16 v8, 0x1401

    :try_start_2
    iget v0, p0, Lcom/dchoc/opengl/OGLTexture;->mColorDepth:I

    packed-switch v0, :pswitch_data_0

    move v5, v2

    :goto_3
    iget v0, p0, Lcom/dchoc/opengl/OGLTexture;->mWidth:I

    iget v4, p0, Lcom/dchoc/opengl/OGLTexture;->mHeight:I

    mul-int/2addr v0, v4

    mul-int/lit8 v0, v0, 0x4

    if-eqz v5, :cond_7

    iget v0, p0, Lcom/dchoc/opengl/OGLTexture;->mWidth:I

    iget v4, p0, Lcom/dchoc/opengl/OGLTexture;->mHeight:I

    mul-int/2addr v0, v4

    mul-int/lit8 v0, v0, 0x2

    move v4, v0

    :goto_4
    sget-boolean v0, Lcom/dchoc/opengl/OGLTexture;->smUsePreAllocatedBuffer:Z

    if-eqz v0, :cond_3

    sget v0, Lcom/dchoc/opengl/OGLTexture;->smPreAllocatedBufferSize:I

    if-le v4, v0, :cond_2

    move v0, v1

    :goto_5
    if-eqz v0, :cond_4

    const/4 v0, 0x0

    sput-object v0, Lcom/dchoc/opengl/OGLTexture;->smPreAllocatedByteBuffer:Ljava/nio/ByteBuffer;

    invoke-static {v4}, Lcom/dchoc/opengl/BufferUtils;->createByteBuffer(I)Ljava/nio/ByteBuffer;

    move-result-object v9

    :goto_6
    if-eqz v5, :cond_5

    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v0

    invoke-virtual {v9, v0}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->asShortBuffer()Ljava/nio/ShortBuffer;

    move-result-object v9

    iget v0, p0, Lcom/dchoc/opengl/OGLTexture;->mColorDepth:I

    invoke-static {v9, v0}, Lcom/dchoc/opengl/PNGDecoder;->decodeRGBAIntoShortBuffer(Ljava/nio/ShortBuffer;I)V

    :goto_7
    invoke-virtual {v9}, Ljava/nio/Buffer;->flip()Ljava/nio/Buffer;

    const/16 v1, 0xde1

    const/4 v2, 0x0

    iget v4, p0, Lcom/dchoc/opengl/OGLTexture;->mWidth:I

    iget v5, p0, Lcom/dchoc/opengl/OGLTexture;->mHeight:I

    const/4 v6, 0x0

    move-object v0, p1

    move v7, v3

    invoke-interface/range {v0 .. v9}, Ljavax/microedition/khronos/opengles/GL11;->glTexImage2D(IIIIIIIILjava/nio/Buffer;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    :goto_8
    :try_start_3
    invoke-virtual {v10}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_2

    :goto_9
    iput v11, p0, Lcom/dchoc/opengl/OGLTexture;->mID:I

    goto/16 :goto_2

    :pswitch_0
    const/16 v3, 0x1907

    const v8, 0x8363

    move v5, v1

    goto :goto_3

    :pswitch_1
    const v8, 0x8033

    move v5, v1

    goto :goto_3

    :pswitch_2
    const v8, 0x8034

    move v5, v1

    goto :goto_3

    :cond_2
    :try_start_4
    sget-object v0, Lcom/dchoc/opengl/OGLTexture;->smPreAllocatedByteBuffer:Ljava/nio/ByteBuffer;

    if-nez v0, :cond_6

    move v0, v1

    goto :goto_5

    :cond_3
    move v0, v1

    goto :goto_5

    :cond_4
    sget-object v0, Lcom/dchoc/opengl/OGLTexture;->smPreAllocatedByteBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    sget-object v9, Lcom/dchoc/opengl/OGLTexture;->smPreAllocatedByteBuffer:Ljava/nio/ByteBuffer;

    goto :goto_6

    :cond_5
    invoke-static {v9}, Lcom/dchoc/opengl/PNGDecoder;->decodeRGBA_8888(Ljava/nio/ByteBuffer;)V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_1

    goto :goto_7

    :catch_1
    move-exception v0

    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "OGLTexture.load() - decoder error "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    goto :goto_8

    :catch_2
    move-exception v0

    goto :goto_9

    :cond_6
    move v0, v2

    goto :goto_5

    :cond_7
    move v4, v0

    goto :goto_4

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public unload(Ljavax/microedition/khronos/opengles/GL11;)V
    .locals 3

    const/4 v2, 0x1

    sget-object v0, Lcom/dchoc/opengl/OGLTexture;->smUnloadTextureNameBuffer:Ljava/nio/IntBuffer;

    if-nez v0, :cond_0

    invoke-static {v2}, Lcom/dchoc/opengl/BufferUtils;->createIntBuffer(I)Ljava/nio/IntBuffer;

    move-result-object v0

    sput-object v0, Lcom/dchoc/opengl/OGLTexture;->smUnloadTextureNameBuffer:Ljava/nio/IntBuffer;

    :cond_0
    sget-object v0, Lcom/dchoc/opengl/OGLTexture;->smUnloadTextureNameBuffer:Ljava/nio/IntBuffer;

    invoke-virtual {v0}, Ljava/nio/IntBuffer;->clear()Ljava/nio/Buffer;

    sget-object v0, Lcom/dchoc/opengl/OGLTexture;->smUnloadTextureNameBuffer:Ljava/nio/IntBuffer;

    iget v1, p0, Lcom/dchoc/opengl/OGLTexture;->mID:I

    invoke-virtual {v0, v1}, Ljava/nio/IntBuffer;->put(I)Ljava/nio/IntBuffer;

    sget-object v0, Lcom/dchoc/opengl/OGLTexture;->smUnloadTextureNameBuffer:Ljava/nio/IntBuffer;

    invoke-virtual {v0}, Ljava/nio/IntBuffer;->flip()Ljava/nio/Buffer;

    sget-object v0, Lcom/dchoc/opengl/OGLTexture;->smUnloadTextureNameBuffer:Ljava/nio/IntBuffer;

    invoke-interface {p1, v2, v0}, Ljavax/microedition/khronos/opengles/GL11;->glDeleteTextures(ILjava/nio/IntBuffer;)V

    return-void
.end method
