.class public Lcom/dchoc/spriteobject/SpriteObject;
.super Ljava/lang/Object;


# static fields
.field public static ANIMATION_SPEED_X1:I = 0x0

.field public static final CACHE_GRAPHICS_BUFFERS:Z = false

.field public static final LOOP_ANIMATION_PREFERENCE:I = -0x2

.field public static final LOOP_FOREVER:I = -0x1

.field public static TIME_ACCURACY:I

.field public static smEnableTexturePurging:Z

.field private static smFrameBufferCaching:Z

.field private static smFrameCacheFree:Ljava/util/Vector;

.field private static smFrameCacheUsed:Ljava/util/Vector;


# instance fields
.field private mAnimationSpeed:I

.field private mAnimations:[Lcom/dchoc/spriteobject/Animation;

.field private mCurrentAnimation:Lcom/dchoc/spriteobject/Animation;

.field private mCurrentFrameIndex:I

.field private mElapsedTime:I

.field private mForceEachFrame:Z

.field private mLoopCount:I

.field private mLoopCounter:I

.field private mLoopedCount:I

.field private mReversed:Z


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const/4 v1, 0x1

    const/4 v0, 0x0

    sput-boolean v0, Lcom/dchoc/spriteobject/SpriteObject;->smFrameBufferCaching:Z

    const/16 v0, 0xa

    sput v0, Lcom/dchoc/spriteobject/SpriteObject;->TIME_ACCURACY:I

    sget v0, Lcom/dchoc/spriteobject/SpriteObject;->TIME_ACCURACY:I

    shl-int v0, v1, v0

    sput v0, Lcom/dchoc/spriteobject/SpriteObject;->ANIMATION_SPEED_X1:I

    sput-boolean v1, Lcom/dchoc/spriteobject/SpriteObject;->smEnableTexturePurging:Z

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget v0, Lcom/dchoc/spriteobject/SpriteObject;->ANIMATION_SPEED_X1:I

    iput v0, p0, Lcom/dchoc/spriteobject/SpriteObject;->mAnimationSpeed:I

    return-void
.end method

.method public constructor <init>(I)V
    .locals 1

    invoke-static {p1}, Lcom/dchoc/spriteobject/DavinciUtilities;->loadAnimation(I)Lcom/dchoc/spriteobject/Animation;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/dchoc/spriteobject/SpriteObject;-><init>(Lcom/dchoc/spriteobject/Animation;)V

    return-void
.end method

.method public constructor <init>(IZI)V
    .locals 1

    invoke-static {p1, p2, p3}, Lcom/dchoc/spriteobject/DavinciUtilities;->loadAnimation(IZI)Lcom/dchoc/spriteobject/Animation;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/dchoc/spriteobject/SpriteObject;-><init>(Lcom/dchoc/spriteobject/Animation;)V

    return-void
.end method

.method public constructor <init>(Lcom/dchoc/spriteobject/Animation;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget v0, Lcom/dchoc/spriteobject/SpriteObject;->ANIMATION_SPEED_X1:I

    iput v0, p0, Lcom/dchoc/spriteobject/SpriteObject;->mAnimationSpeed:I

    const/4 v0, 0x0

    const/4 v1, -0x2

    invoke-direct {p0, v0, p1, v1}, Lcom/dchoc/spriteobject/SpriteObject;->set([Lcom/dchoc/spriteobject/Animation;Lcom/dchoc/spriteobject/Animation;I)V

    return-void
.end method

.method public constructor <init>(Lcom/dchoc/spriteobject/Animation;Z)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget v0, Lcom/dchoc/spriteobject/SpriteObject;->ANIMATION_SPEED_X1:I

    iput v0, p0, Lcom/dchoc/spriteobject/SpriteObject;->mAnimationSpeed:I

    const/4 v1, 0x0

    if-eqz p2, :cond_0

    const/4 v0, -0x1

    :goto_0
    invoke-direct {p0, v1, p1, v0}, Lcom/dchoc/spriteobject/SpriteObject;->set([Lcom/dchoc/spriteobject/Animation;Lcom/dchoc/spriteobject/Animation;I)V

    return-void

    :cond_0
    const/4 v0, 0x1

    goto :goto_0
.end method

.method public constructor <init>([I)V
    .locals 1

    invoke-static {p1}, Lcom/dchoc/spriteobject/DavinciUtilities;->loadAnimations([I)[Lcom/dchoc/spriteobject/Animation;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/dchoc/spriteobject/SpriteObject;-><init>([Lcom/dchoc/spriteobject/Animation;)V

    return-void
.end method

.method public constructor <init>([Lcom/dchoc/spriteobject/Animation;)V
    .locals 4

    const/4 v3, 0x0

    const/4 v2, -0x2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget v0, Lcom/dchoc/spriteobject/SpriteObject;->ANIMATION_SPEED_X1:I

    iput v0, p0, Lcom/dchoc/spriteobject/SpriteObject;->mAnimationSpeed:I

    array-length v0, p1

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    const/4 v0, 0x0

    aget-object v0, p1, v0

    invoke-direct {p0, v3, v0, v2}, Lcom/dchoc/spriteobject/SpriteObject;->set([Lcom/dchoc/spriteobject/Animation;Lcom/dchoc/spriteobject/Animation;I)V

    :goto_0
    return-void

    :cond_0
    invoke-direct {p0, p1, v3, v2}, Lcom/dchoc/spriteobject/SpriteObject;->set([Lcom/dchoc/spriteobject/Animation;Lcom/dchoc/spriteobject/Animation;I)V

    goto :goto_0
.end method

.method public constructor <init>([Lcom/dchoc/spriteobject/Animation;Z)V
    .locals 4

    const/4 v3, 0x0

    const/4 v0, -0x1

    const/4 v1, 0x1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget v2, Lcom/dchoc/spriteobject/SpriteObject;->ANIMATION_SPEED_X1:I

    iput v2, p0, Lcom/dchoc/spriteobject/SpriteObject;->mAnimationSpeed:I

    array-length v2, p1

    if-ne v2, v1, :cond_1

    const/4 v2, 0x0

    aget-object v2, p1, v2

    if-eqz p2, :cond_0

    :goto_0
    invoke-direct {p0, v3, v2, v0}, Lcom/dchoc/spriteobject/SpriteObject;->set([Lcom/dchoc/spriteobject/Animation;Lcom/dchoc/spriteobject/Animation;I)V

    :goto_1
    return-void

    :cond_0
    move v0, v1

    goto :goto_0

    :cond_1
    if-eqz p2, :cond_2

    :goto_2
    invoke-direct {p0, p1, v3, v0}, Lcom/dchoc/spriteobject/SpriteObject;->set([Lcom/dchoc/spriteobject/Animation;Lcom/dchoc/spriteobject/Animation;I)V

    goto :goto_1

    :cond_2
    move v0, v1

    goto :goto_2
.end method

.method public constructor <init>([Ljava/lang/Object;Z)V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget v0, Lcom/dchoc/spriteobject/SpriteObject;->ANIMATION_SPEED_X1:I

    iput v0, p0, Lcom/dchoc/spriteobject/SpriteObject;->mAnimationSpeed:I

    array-length v0, p1

    new-array v2, v0, [Lcom/dchoc/spriteobject/Animation;

    array-length v0, p1

    :goto_0
    add-int/lit8 v1, v0, -0x1

    if-ltz v1, :cond_0

    aget-object v0, p1, v1

    check-cast v0, Lcom/dchoc/spriteobject/Animation;

    aput-object v0, v2, v1

    move v0, v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    if-eqz p2, :cond_1

    const/4 v0, -0x1

    :goto_1
    invoke-direct {p0, v2, v1, v0}, Lcom/dchoc/spriteobject/SpriteObject;->set([Lcom/dchoc/spriteobject/Animation;Lcom/dchoc/spriteobject/Animation;I)V

    return-void

    :cond_1
    const/4 v0, 0x1

    goto :goto_1
.end method

.method private checkHD()Z
    .locals 6

    const/4 v2, 0x0

    const/4 v5, -0x1

    const/4 v1, 0x1

    const/4 v0, 0x0

    iget-object v3, p0, Lcom/dchoc/spriteobject/SpriteObject;->mCurrentAnimation:Lcom/dchoc/spriteobject/Animation;

    if-nez v3, :cond_1

    :cond_0
    :goto_0
    return v0

    :cond_1
    iget-object v3, p0, Lcom/dchoc/spriteobject/SpriteObject;->mCurrentAnimation:Lcom/dchoc/spriteobject/Animation;

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/Animation;->checkHD()I

    move-result v4

    if-eq v4, v5, :cond_0

    :try_start_0
    new-instance v3, Lcom/dchoc/spriteobject/Animation;

    const/4 v0, 0x1

    const/4 v5, 0x0

    invoke-direct {v3, v4, v0, v5}, Lcom/dchoc/spriteobject/Animation;-><init>(IZI)V

    const/4 v0, 0x1

    invoke-static {v3, v0}, Lcom/dchoc/spriteobject/DavinciUtilities;->modRefCounters(Lcom/dchoc/spriteobject/Animation;I)V

    invoke-virtual {p0}, Lcom/dchoc/spriteobject/SpriteObject;->getCurrentAnimationIndex()I

    move-result v4

    iget-object v0, p0, Lcom/dchoc/spriteobject/SpriteObject;->mAnimations:[Lcom/dchoc/spriteobject/Animation;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/dchoc/spriteobject/SpriteObject;->mAnimations:[Lcom/dchoc/spriteobject/Animation;

    iget-object v5, p0, Lcom/dchoc/spriteobject/SpriteObject;->mAnimations:[Lcom/dchoc/spriteobject/Animation;

    aput-object v3, v5, v4

    :goto_1
    iget v3, p0, Lcom/dchoc/spriteobject/SpriteObject;->mLoopCount:I

    invoke-direct {p0, v0, v2, v3}, Lcom/dchoc/spriteobject/SpriteObject;->set([Lcom/dchoc/spriteobject/Animation;Lcom/dchoc/spriteobject/Animation;I)V

    if-eqz v4, :cond_2

    iget v0, p0, Lcom/dchoc/spriteobject/SpriteObject;->mLoopCount:I

    iget-boolean v3, p0, Lcom/dchoc/spriteobject/SpriteObject;->mForceEachFrame:Z

    invoke-virtual {p0, v4, v0, v3}, Lcom/dchoc/spriteobject/SpriteObject;->setAnimation(IIZ)V

    :cond_2
    const/4 v0, -0x1

    invoke-static {v2, v0}, Lcom/dchoc/spriteobject/DavinciUtilities;->modRefCounters(Lcom/dchoc/spriteobject/Animation;I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :goto_2
    move v0, v1

    goto :goto_0

    :catch_0
    move-exception v0

    goto :goto_2

    :cond_3
    move-object v0, v2

    move-object v2, v3

    goto :goto_1
.end method

.method public static disableTexturePurging()V
    .locals 1

    const/4 v0, 0x0

    sput-boolean v0, Lcom/dchoc/spriteobject/SpriteObject;->smEnableTexturePurging:Z

    return-void
.end method

.method public static enableTexturePurging()V
    .locals 1

    const/4 v0, 0x1

    sput-boolean v0, Lcom/dchoc/spriteobject/SpriteObject;->smEnableTexturePurging:Z

    return-void
.end method

.method private static getPow2(I)I
    .locals 1

    const/4 v0, 0x4

    :goto_0
    if-ge v0, p0, :cond_0

    shl-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return v0
.end method

.method public static isFrameBufferCachingEnabled()Z
    .locals 1

    sget-boolean v0, Lcom/dchoc/spriteobject/SpriteObject;->smFrameBufferCaching:Z

    return v0
.end method

.method private set([Lcom/dchoc/spriteobject/Animation;Lcom/dchoc/spriteobject/Animation;I)V
    .locals 3

    const/4 v2, 0x1

    iget-object v0, p0, Lcom/dchoc/spriteobject/SpriteObject;->mAnimations:[Lcom/dchoc/spriteobject/Animation;

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/dchoc/spriteobject/SpriteObject;->freeResources()V

    :cond_0
    :goto_0
    iput-object p1, p0, Lcom/dchoc/spriteobject/SpriteObject;->mAnimations:[Lcom/dchoc/spriteobject/Animation;

    if-eqz p1, :cond_2

    array-length v0, p1

    :goto_1
    add-int/lit8 v0, v0, -0x1

    if-ltz v0, :cond_3

    aget-object v1, p1, v0

    invoke-static {v1, v2}, Lcom/dchoc/spriteobject/DavinciUtilities;->modRefCounters(Lcom/dchoc/spriteobject/Animation;I)V

    goto :goto_1

    :cond_1
    iget-object v0, p0, Lcom/dchoc/spriteobject/SpriteObject;->mCurrentAnimation:Lcom/dchoc/spriteobject/Animation;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/spriteobject/SpriteObject;->mCurrentAnimation:Lcom/dchoc/spriteobject/Animation;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/Animation;->freeResources()V

    goto :goto_0

    :cond_2
    invoke-static {p2, v2}, Lcom/dchoc/spriteobject/DavinciUtilities;->modRefCounters(Lcom/dchoc/spriteobject/Animation;I)V

    iput-object p2, p0, Lcom/dchoc/spriteobject/SpriteObject;->mCurrentAnimation:Lcom/dchoc/spriteobject/Animation;

    :cond_3
    const/4 v0, 0x0

    invoke-virtual {p0, v0, p3, v2}, Lcom/dchoc/spriteobject/SpriteObject;->setAnimation(IIZ)V

    return-void
.end method

.method public static setFrameBufferCaching(Z)V
    .locals 2

    const/4 v1, 0x0

    sget-boolean v0, Lcom/dchoc/spriteobject/SpriteObject;->smFrameBufferCaching:Z

    if-eqz v0, :cond_0

    if-nez p0, :cond_0

    sput-object v1, Lcom/dchoc/spriteobject/SpriteObject;->smFrameCacheUsed:Ljava/util/Vector;

    sput-object v1, Lcom/dchoc/spriteobject/SpriteObject;->smFrameCacheFree:Ljava/util/Vector;

    :cond_0
    sput-boolean p0, Lcom/dchoc/spriteobject/SpriteObject;->smFrameBufferCaching:Z

    return-void
.end method


# virtual methods
.method public clone()Lcom/dchoc/spriteobject/SpriteObject;
    .locals 6

    const/4 v0, 0x1

    const/4 v1, 0x0

    const/4 v5, -0x1

    iget v2, p0, Lcom/dchoc/spriteobject/SpriteObject;->mLoopCount:I

    const/4 v3, -0x2

    if-ne v2, v3, :cond_1

    iget-object v0, p0, Lcom/dchoc/spriteobject/SpriteObject;->mAnimations:[Lcom/dchoc/spriteobject/Animation;

    if-nez v0, :cond_0

    new-instance v0, Lcom/dchoc/spriteobject/SpriteObject;

    iget-object v1, p0, Lcom/dchoc/spriteobject/SpriteObject;->mCurrentAnimation:Lcom/dchoc/spriteobject/Animation;

    invoke-direct {v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;-><init>(Lcom/dchoc/spriteobject/Animation;)V

    :goto_0
    return-object v0

    :cond_0
    new-instance v0, Lcom/dchoc/spriteobject/SpriteObject;

    iget-object v1, p0, Lcom/dchoc/spriteobject/SpriteObject;->mAnimations:[Lcom/dchoc/spriteobject/Animation;

    invoke-direct {v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;-><init>([Lcom/dchoc/spriteobject/Animation;)V

    goto :goto_0

    :cond_1
    iget-object v2, p0, Lcom/dchoc/spriteobject/SpriteObject;->mAnimations:[Lcom/dchoc/spriteobject/Animation;

    if-nez v2, :cond_3

    new-instance v2, Lcom/dchoc/spriteobject/SpriteObject;

    iget-object v3, p0, Lcom/dchoc/spriteobject/SpriteObject;->mCurrentAnimation:Lcom/dchoc/spriteobject/Animation;

    iget v4, p0, Lcom/dchoc/spriteobject/SpriteObject;->mLoopCount:I

    if-ne v4, v5, :cond_2

    :goto_1
    invoke-direct {v2, v3, v0}, Lcom/dchoc/spriteobject/SpriteObject;-><init>(Lcom/dchoc/spriteobject/Animation;Z)V

    move-object v0, v2

    goto :goto_0

    :cond_2
    move v0, v1

    goto :goto_1

    :cond_3
    new-instance v2, Lcom/dchoc/spriteobject/SpriteObject;

    iget-object v3, p0, Lcom/dchoc/spriteobject/SpriteObject;->mAnimations:[Lcom/dchoc/spriteobject/Animation;

    iget v4, p0, Lcom/dchoc/spriteobject/SpriteObject;->mLoopCount:I

    if-ne v4, v5, :cond_4

    :goto_2
    invoke-direct {v2, v3, v0}, Lcom/dchoc/spriteobject/SpriteObject;-><init>([Lcom/dchoc/spriteobject/Animation;Z)V

    move-object v0, v2

    goto :goto_0

    :cond_4
    move v0, v1

    goto :goto_2
.end method

.method public bridge synthetic clone()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/dchoc/spriteobject/SpriteObject;->clone()Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    return-object v0
.end method

.method public copyTo(Lcom/dchoc/spriteobject/SpriteObject;)V
    .locals 3

    iget-object v0, p0, Lcom/dchoc/spriteobject/SpriteObject;->mAnimations:[Lcom/dchoc/spriteobject/Animation;

    iget-object v1, p0, Lcom/dchoc/spriteobject/SpriteObject;->mCurrentAnimation:Lcom/dchoc/spriteobject/Animation;

    iget v2, p0, Lcom/dchoc/spriteobject/SpriteObject;->mLoopCount:I

    invoke-direct {p1, v0, v1, v2}, Lcom/dchoc/spriteobject/SpriteObject;->set([Lcom/dchoc/spriteobject/Animation;Lcom/dchoc/spriteobject/Animation;I)V

    return-void
.end method

.method public draw(FF)V
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, v0}, Lcom/dchoc/spriteobject/SpriteObject;->draw(FFI)V

    return-void
.end method

.method public draw(FFI)V
    .locals 10

    const/high16 v9, -0x1000000

    invoke-direct {p0}, Lcom/dchoc/spriteobject/SpriteObject;->checkHD()Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    invoke-virtual {p0}, Lcom/dchoc/spriteobject/SpriteObject;->getElapsedTime()I

    move-result v1

    invoke-virtual {p0}, Lcom/dchoc/spriteobject/SpriteObject;->isLooping()Z

    move-result v2

    invoke-virtual {p0}, Lcom/dchoc/spriteobject/SpriteObject;->hasAnimationTimeline()Z

    move-result v3

    iget-object v4, p0, Lcom/dchoc/spriteobject/SpriteObject;->mCurrentAnimation:Lcom/dchoc/spriteobject/Animation;

    iget-object v0, p0, Lcom/dchoc/spriteobject/SpriteObject;->mCurrentAnimation:Lcom/dchoc/spriteobject/Animation;

    if-eqz v0, :cond_0

    const v0, -0x7f7f80

    if-eqz v3, :cond_2

    const/4 v0, 0x0

    invoke-virtual {v4, v0, v1, v2}, Lcom/dchoc/spriteobject/Animation;->getTimelineValue(IIZ)I

    move-result v0

    :cond_2
    and-int v5, v0, v9

    ushr-int/lit8 v5, v5, 0x18

    if-eqz v5, :cond_0

    iget-object v6, p0, Lcom/dchoc/spriteobject/SpriteObject;->mCurrentAnimation:Lcom/dchoc/spriteobject/Animation;

    invoke-virtual {v6}, Lcom/dchoc/spriteobject/Animation;->isCustomScale()Z

    move-result v6

    if-eqz v6, :cond_3

    invoke-static {}, Lcom/dchoc/opengl/OGL;->getScaleX()F

    move-result v6

    invoke-static {}, Lcom/dchoc/opengl/OGL;->getScaleY()F

    move-result v7

    iget-object v8, p0, Lcom/dchoc/spriteobject/SpriteObject;->mCurrentAnimation:Lcom/dchoc/spriteobject/Animation;

    invoke-virtual {v8}, Lcom/dchoc/spriteobject/Animation;->getCustomScaleValue()F

    move-result v8

    invoke-static {}, Lcom/dchoc/opengl/OGL;->pushParameters()Lcom/dchoc/opengl/OGLParameters;

    mul-float/2addr v6, v8

    mul-float/2addr v7, v8

    invoke-static {v6, v7}, Lcom/dchoc/opengl/OGL;->setScale(FF)V

    :cond_3
    if-eqz v3, :cond_4

    invoke-static {}, Lcom/dchoc/opengl/OGL;->pushParameters()Lcom/dchoc/opengl/OGLParameters;

    invoke-virtual {p0}, Lcom/dchoc/spriteobject/SpriteObject;->getTimelineX()I

    move-result v6

    int-to-float v6, v6

    add-float/2addr p1, v6

    invoke-virtual {p0}, Lcom/dchoc/spriteobject/SpriteObject;->getTimelineY()I

    move-result v6

    int-to-float v6, v6

    add-float/2addr p2, v6

    const/4 v6, 0x5

    invoke-virtual {v4, v6, v1, v2}, Lcom/dchoc/spriteobject/Animation;->getTimelineValue(IIZ)I

    move-result v6

    const/4 v7, 0x3

    invoke-virtual {v4, v7, v1, v2}, Lcom/dchoc/spriteobject/Animation;->getTimelineValue(IIZ)I

    move-result v7

    const/4 v8, 0x4

    invoke-virtual {v4, v8, v1, v2}, Lcom/dchoc/spriteobject/Animation;->getTimelineValue(IIZ)I

    move-result v2

    invoke-static {}, Lcom/dchoc/opengl/OGL;->getParameters()Lcom/dchoc/opengl/OGLParameters;

    move-result-object v8

    invoke-virtual {v8}, Lcom/dchoc/opengl/OGLParameters;->getColorModification()I

    move-result v8

    and-int/2addr v8, v9

    ushr-int/lit8 v8, v8, 0x18

    add-int/2addr v5, v8

    const/16 v8, 0xff

    invoke-static {v5, v8}, Ljava/lang/Math;->max(II)I

    move-result v5

    const v8, 0xffffff

    and-int/2addr v0, v8

    shl-int/lit8 v5, v5, 0x18

    add-int/2addr v0, v5

    invoke-static {p1, p2}, Lcom/dchoc/opengl/OGL;->setPivot(FF)V

    invoke-static {v6}, Lcom/dchoc/opengl/OGL;->setAngleInt(I)V

    invoke-static {v7, v2}, Lcom/dchoc/opengl/OGL;->setScaleInt(II)V

    invoke-static {v0}, Lcom/dchoc/opengl/OGL;->setColorModification(I)V

    :cond_4
    invoke-virtual {v4, p1, p2, p3, v1}, Lcom/dchoc/spriteobject/Animation;->doDraw(FFII)V

    if-eqz v3, :cond_5

    invoke-static {}, Lcom/dchoc/opengl/OGL;->popParameters()V

    :cond_5
    iget-object v0, p0, Lcom/dchoc/spriteobject/SpriteObject;->mCurrentAnimation:Lcom/dchoc/spriteobject/Animation;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/Animation;->isCustomScale()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/dchoc/opengl/OGL;->popParameters()V

    goto/16 :goto_0
.end method

.method public draw(II)V
    .locals 3

    int-to-float v0, p1

    int-to-float v1, p2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lcom/dchoc/spriteobject/SpriteObject;->draw(FFI)V

    return-void
.end method

.method public drawAligned(IIII)V
    .locals 2

    iget-object v0, p0, Lcom/dchoc/spriteobject/SpriteObject;->mCurrentAnimation:Lcom/dchoc/spriteobject/Animation;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/dchoc/spriteobject/SpriteObject;->mCurrentAnimation:Lcom/dchoc/spriteobject/Animation;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/Animation;->getAlignment()I

    move-result v0

    :goto_0
    and-int/lit8 v1, v0, 0x8

    if-eqz v1, :cond_3

    add-int/2addr p2, p4

    :cond_0
    :goto_1
    and-int/lit8 v1, v0, 0x20

    if-eqz v1, :cond_4

    add-int/2addr p1, p3

    :cond_1
    :goto_2
    invoke-virtual {p0, p1, p2}, Lcom/dchoc/spriteobject/SpriteObject;->draw(II)V

    return-void

    :cond_2
    const/4 v0, 0x0

    goto :goto_0

    :cond_3
    and-int/lit8 v1, v0, 0x4

    if-eqz v1, :cond_0

    shr-int/lit8 v1, p4, 0x1

    add-int/2addr p2, v1

    goto :goto_1

    :cond_4
    and-int/lit8 v0, v0, 0x10

    if-eqz v0, :cond_1

    shr-int/lit8 v0, p3, 0x1

    add-int/2addr p1, v0

    goto :goto_2
.end method

.method public freeResources()V
    .locals 3

    const/4 v2, 0x0

    iget-object v0, p0, Lcom/dchoc/spriteobject/SpriteObject;->mAnimations:[Lcom/dchoc/spriteobject/Animation;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/dchoc/spriteobject/SpriteObject;->mAnimations:[Lcom/dchoc/spriteobject/Animation;

    array-length v0, v0

    :goto_0
    add-int/lit8 v0, v0, -0x1

    if-ltz v0, :cond_0

    iget-object v1, p0, Lcom/dchoc/spriteobject/SpriteObject;->mAnimations:[Lcom/dchoc/spriteobject/Animation;

    aget-object v1, v1, v0

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/Animation;->freeResources()V

    goto :goto_0

    :cond_0
    sget-boolean v0, Lcom/dchoc/spriteobject/SpriteObject;->smEnableTexturePurging:Z

    if-eqz v0, :cond_1

    invoke-static {}, Lcom/dchoc/spriteobject/DavinciUtilities;->releaseUnreferencedImages()V

    :cond_1
    iput-object v2, p0, Lcom/dchoc/spriteobject/SpriteObject;->mAnimations:[Lcom/dchoc/spriteobject/Animation;

    :cond_2
    :goto_1
    iput-object v2, p0, Lcom/dchoc/spriteobject/SpriteObject;->mCurrentAnimation:Lcom/dchoc/spriteobject/Animation;

    return-void

    :cond_3
    iget-object v0, p0, Lcom/dchoc/spriteobject/SpriteObject;->mCurrentAnimation:Lcom/dchoc/spriteobject/Animation;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/dchoc/spriteobject/SpriteObject;->mCurrentAnimation:Lcom/dchoc/spriteobject/Animation;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/Animation;->freeResources()V

    sget-boolean v0, Lcom/dchoc/spriteobject/SpriteObject;->smEnableTexturePurging:Z

    if-eqz v0, :cond_2

    invoke-static {}, Lcom/dchoc/spriteobject/DavinciUtilities;->releaseUnreferencedImages()V

    goto :goto_1
.end method

.method public getAnimationCount()I
    .locals 1

    iget-object v0, p0, Lcom/dchoc/spriteobject/SpriteObject;->mAnimations:[Lcom/dchoc/spriteobject/Animation;

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/dchoc/spriteobject/SpriteObject;->mCurrentAnimation:Lcom/dchoc/spriteobject/Animation;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/dchoc/spriteobject/SpriteObject;->mAnimations:[Lcom/dchoc/spriteobject/Animation;

    array-length v0, v0

    goto :goto_0
.end method

.method public getAnimationLength()I
    .locals 1

    iget-object v0, p0, Lcom/dchoc/spriteobject/SpriteObject;->mCurrentAnimation:Lcom/dchoc/spriteobject/Animation;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_0
    iget-object v0, p0, Lcom/dchoc/spriteobject/SpriteObject;->mCurrentAnimation:Lcom/dchoc/spriteobject/Animation;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/Animation;->getDuration()I

    move-result v0

    goto :goto_0
.end method

.method public getBundleDependencies()[I
    .locals 1

    iget-object v0, p0, Lcom/dchoc/spriteobject/SpriteObject;->mCurrentAnimation:Lcom/dchoc/spriteobject/Animation;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/Animation;->getBundleDependencies()[I

    move-result-object v0

    return-object v0
.end method

.method public getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;
    .locals 1

    iget v0, p0, Lcom/dchoc/spriteobject/SpriteObject;->mCurrentFrameIndex:I

    invoke-virtual {p0, v0}, Lcom/dchoc/spriteobject/SpriteObject;->getCurrentAnimationFrame(I)Lcom/dchoc/spriteobject/AnimationFrame;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    :goto_0
    return-object v0

    :cond_0
    invoke-virtual {v0, p1}, Lcom/dchoc/spriteobject/AnimationFrame;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    goto :goto_0
.end method

.method public getCollisionBoxes()[Lcom/dchoc/spriteobject/CollisionBox;
    .locals 1

    iget v0, p0, Lcom/dchoc/spriteobject/SpriteObject;->mCurrentFrameIndex:I

    invoke-virtual {p0, v0}, Lcom/dchoc/spriteobject/SpriteObject;->getCurrentAnimationFrame(I)Lcom/dchoc/spriteobject/AnimationFrame;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    :goto_0
    return-object v0

    :cond_0
    invoke-virtual {v0}, Lcom/dchoc/spriteobject/AnimationFrame;->getCollisionBoxes()[Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    goto :goto_0
.end method

.method public getCollisionPolygon()[F
    .locals 1

    iget v0, p0, Lcom/dchoc/spriteobject/SpriteObject;->mCurrentFrameIndex:I

    invoke-virtual {p0, v0}, Lcom/dchoc/spriteobject/SpriteObject;->getCurrentAnimationFrame(I)Lcom/dchoc/spriteobject/AnimationFrame;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    :goto_0
    return-object v0

    :cond_0
    invoke-virtual {v0}, Lcom/dchoc/spriteobject/AnimationFrame;->getCollisionPolygon()[F

    move-result-object v0

    goto :goto_0
.end method

.method public getCurrentAnimationData()Lcom/dchoc/spriteobject/Animation;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/spriteobject/SpriteObject;->mCurrentAnimation:Lcom/dchoc/spriteobject/Animation;

    return-object v0
.end method

.method public getCurrentAnimationFrame(I)Lcom/dchoc/spriteobject/AnimationFrame;
    .locals 3

    const/4 v0, 0x0

    iget-object v1, p0, Lcom/dchoc/spriteobject/SpriteObject;->mCurrentAnimation:Lcom/dchoc/spriteobject/Animation;

    if-nez v1, :cond_1

    :cond_0
    :goto_0
    return-object v0

    :cond_1
    add-int/lit8 v1, p1, 0x1

    iget-object v2, p0, Lcom/dchoc/spriteobject/SpriteObject;->mCurrentAnimation:Lcom/dchoc/spriteobject/Animation;

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/Animation;->getFrameCount()I

    move-result v2

    if-gt v1, v2, :cond_0

    iget-object v0, p0, Lcom/dchoc/spriteobject/SpriteObject;->mCurrentAnimation:Lcom/dchoc/spriteobject/Animation;

    invoke-virtual {v0, p1}, Lcom/dchoc/spriteobject/Animation;->getFrame(I)Lcom/dchoc/spriteobject/AnimationFrame;

    move-result-object v0

    goto :goto_0
.end method

.method public getCurrentAnimationIndex()I
    .locals 3

    const/4 v0, 0x0

    iget-object v1, p0, Lcom/dchoc/spriteobject/SpriteObject;->mAnimations:[Lcom/dchoc/spriteobject/Animation;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/dchoc/spriteobject/SpriteObject;->mCurrentAnimation:Lcom/dchoc/spriteobject/Animation;

    if-nez v1, :cond_1

    :cond_0
    return v0

    :cond_1
    :goto_0
    iget-object v1, p0, Lcom/dchoc/spriteobject/SpriteObject;->mCurrentAnimation:Lcom/dchoc/spriteobject/Animation;

    iget-object v2, p0, Lcom/dchoc/spriteobject/SpriteObject;->mAnimations:[Lcom/dchoc/spriteobject/Animation;

    aget-object v2, v2, v0

    if-eq v1, v2, :cond_0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method public getCurrentAnimationResourceID()I
    .locals 1

    iget-object v0, p0, Lcom/dchoc/spriteobject/SpriteObject;->mCurrentAnimation:Lcom/dchoc/spriteobject/Animation;

    if-nez v0, :cond_0

    const/4 v0, -0x1

    :goto_0
    return v0

    :cond_0
    iget-object v0, p0, Lcom/dchoc/spriteobject/SpriteObject;->mCurrentAnimation:Lcom/dchoc/spriteobject/Animation;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/Animation;->getResourceID()I

    move-result v0

    goto :goto_0
.end method

.method public getCurrentFrameAlpha()I
    .locals 1

    invoke-virtual {p0}, Lcom/dchoc/spriteobject/SpriteObject;->getCurrentFrameColorModification()I

    move-result v0

    ushr-int/lit8 v0, v0, 0x18

    return v0
.end method

.method public getCurrentFrameColorModification()I
    .locals 4

    invoke-virtual {p0}, Lcom/dchoc/spriteobject/SpriteObject;->hasAnimationTimeline()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/dchoc/spriteobject/SpriteObject;->getElapsedTime()I

    move-result v0

    invoke-virtual {p0}, Lcom/dchoc/spriteobject/SpriteObject;->isLooping()Z

    move-result v1

    iget-object v2, p0, Lcom/dchoc/spriteobject/SpriteObject;->mCurrentAnimation:Lcom/dchoc/spriteobject/Animation;

    const/4 v3, 0x0

    invoke-virtual {v2, v3, v0, v1}, Lcom/dchoc/spriteobject/Animation;->getTimelineValue(IIZ)I

    move-result v0

    :goto_0
    return v0

    :cond_0
    const v0, -0x7f7f80

    goto :goto_0
.end method

.method public getCurrentFrameIndex()I
    .locals 1

    iget v0, p0, Lcom/dchoc/spriteobject/SpriteObject;->mCurrentFrameIndex:I

    return v0
.end method

.method public getElapsedTime()I
    .locals 3

    iget-object v0, p0, Lcom/dchoc/spriteobject/SpriteObject;->mCurrentAnimation:Lcom/dchoc/spriteobject/Animation;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_0
    iget-object v0, p0, Lcom/dchoc/spriteobject/SpriteObject;->mCurrentAnimation:Lcom/dchoc/spriteobject/Animation;

    iget v1, p0, Lcom/dchoc/spriteobject/SpriteObject;->mCurrentFrameIndex:I

    invoke-virtual {v0, v1}, Lcom/dchoc/spriteobject/Animation;->getFrameStartTime(I)I

    move-result v0

    iget v1, p0, Lcom/dchoc/spriteobject/SpriteObject;->mElapsedTime:I

    sget v2, Lcom/dchoc/spriteobject/SpriteObject;->TIME_ACCURACY:I

    shr-int/2addr v1, v2

    add-int/2addr v0, v1

    goto :goto_0
.end method

.method public getFrameCount()I
    .locals 1

    iget-object v0, p0, Lcom/dchoc/spriteobject/SpriteObject;->mCurrentAnimation:Lcom/dchoc/spriteobject/Animation;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_0
    iget-object v0, p0, Lcom/dchoc/spriteobject/SpriteObject;->mCurrentAnimation:Lcom/dchoc/spriteobject/Animation;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/Animation;->getFrameCount()I

    move-result v0

    goto :goto_0
.end method

.method public getFrameHeight()I
    .locals 1

    iget v0, p0, Lcom/dchoc/spriteobject/SpriteObject;->mCurrentFrameIndex:I

    if-ltz v0, :cond_0

    iget v0, p0, Lcom/dchoc/spriteobject/SpriteObject;->mCurrentFrameIndex:I

    invoke-virtual {p0, v0}, Lcom/dchoc/spriteobject/SpriteObject;->getFrameHeight(I)I

    move-result v0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public getFrameHeight(I)I
    .locals 1

    invoke-virtual {p0, p1}, Lcom/dchoc/spriteobject/SpriteObject;->getCurrentAnimationFrame(I)Lcom/dchoc/spriteobject/AnimationFrame;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_0
    invoke-virtual {v0}, Lcom/dchoc/spriteobject/AnimationFrame;->getHeight()I

    move-result v0

    goto :goto_0
.end method

.method public getFrameWidth()I
    .locals 1

    iget v0, p0, Lcom/dchoc/spriteobject/SpriteObject;->mCurrentFrameIndex:I

    if-ltz v0, :cond_0

    iget v0, p0, Lcom/dchoc/spriteobject/SpriteObject;->mCurrentFrameIndex:I

    invoke-virtual {p0, v0}, Lcom/dchoc/spriteobject/SpriteObject;->getFrameWidth(I)I

    move-result v0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public getFrameWidth(I)I
    .locals 1

    invoke-virtual {p0, p1}, Lcom/dchoc/spriteobject/SpriteObject;->getCurrentAnimationFrame(I)Lcom/dchoc/spriteobject/AnimationFrame;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_0
    invoke-virtual {v0}, Lcom/dchoc/spriteobject/AnimationFrame;->getWidth()I

    move-result v0

    goto :goto_0
.end method

.method public getHeight()I
    .locals 1

    iget-object v0, p0, Lcom/dchoc/spriteobject/SpriteObject;->mCurrentAnimation:Lcom/dchoc/spriteobject/Animation;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_0
    iget-object v0, p0, Lcom/dchoc/spriteobject/SpriteObject;->mCurrentAnimation:Lcom/dchoc/spriteobject/Animation;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/Animation;->getHeight()I

    move-result v0

    goto :goto_0
.end method

.method public getLoopedCount()I
    .locals 1

    iget v0, p0, Lcom/dchoc/spriteobject/SpriteObject;->mLoopedCount:I

    return v0
.end method

.method public getPivotX()I
    .locals 1

    iget-object v0, p0, Lcom/dchoc/spriteobject/SpriteObject;->mCurrentAnimation:Lcom/dchoc/spriteobject/Animation;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_0
    iget-object v0, p0, Lcom/dchoc/spriteobject/SpriteObject;->mCurrentAnimation:Lcom/dchoc/spriteobject/Animation;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/Animation;->getX()I

    move-result v0

    goto :goto_0
.end method

.method public getPivotY()I
    .locals 1

    iget-object v0, p0, Lcom/dchoc/spriteobject/SpriteObject;->mCurrentAnimation:Lcom/dchoc/spriteobject/Animation;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_0
    iget-object v0, p0, Lcom/dchoc/spriteobject/SpriteObject;->mCurrentAnimation:Lcom/dchoc/spriteobject/Animation;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/Animation;->getY()I

    move-result v0

    goto :goto_0
.end method

.method public getPolygons()[[F
    .locals 1

    iget v0, p0, Lcom/dchoc/spriteobject/SpriteObject;->mCurrentFrameIndex:I

    invoke-virtual {p0, v0}, Lcom/dchoc/spriteobject/SpriteObject;->getCurrentAnimationFrame(I)Lcom/dchoc/spriteobject/AnimationFrame;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    check-cast v0, [[F

    :goto_0
    return-object v0

    :cond_0
    invoke-virtual {v0}, Lcom/dchoc/spriteobject/AnimationFrame;->getPolygons()[[F

    move-result-object v0

    goto :goto_0
.end method

.method public getTimelineX()I
    .locals 4

    invoke-virtual {p0}, Lcom/dchoc/spriteobject/SpriteObject;->hasAnimationTimeline()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/spriteobject/SpriteObject;->mCurrentAnimation:Lcom/dchoc/spriteobject/Animation;

    const/4 v1, 0x1

    invoke-virtual {p0}, Lcom/dchoc/spriteobject/SpriteObject;->getElapsedTime()I

    move-result v2

    invoke-virtual {p0}, Lcom/dchoc/spriteobject/SpriteObject;->isLooping()Z

    move-result v3

    invoke-virtual {v0, v1, v2, v3}, Lcom/dchoc/spriteobject/Animation;->getTimelineValue(IIZ)I

    move-result v0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public getTimelineY()I
    .locals 4

    invoke-virtual {p0}, Lcom/dchoc/spriteobject/SpriteObject;->hasAnimationTimeline()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/spriteobject/SpriteObject;->mCurrentAnimation:Lcom/dchoc/spriteobject/Animation;

    const/4 v1, 0x2

    invoke-virtual {p0}, Lcom/dchoc/spriteobject/SpriteObject;->getElapsedTime()I

    move-result v2

    invoke-virtual {p0}, Lcom/dchoc/spriteobject/SpriteObject;->isLooping()Z

    move-result v3

    invoke-virtual {v0, v1, v2, v3}, Lcom/dchoc/spriteobject/Animation;->getTimelineValue(IIZ)I

    move-result v0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public getWidth()I
    .locals 1

    iget-object v0, p0, Lcom/dchoc/spriteobject/SpriteObject;->mCurrentAnimation:Lcom/dchoc/spriteobject/Animation;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_0
    iget-object v0, p0, Lcom/dchoc/spriteobject/SpriteObject;->mCurrentAnimation:Lcom/dchoc/spriteobject/Animation;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/Animation;->getWidth()I

    move-result v0

    goto :goto_0
.end method

.method public hasAnimationTimeline()Z
    .locals 1

    iget-object v0, p0, Lcom/dchoc/spriteobject/SpriteObject;->mCurrentAnimation:Lcom/dchoc/spriteobject/Animation;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/spriteobject/SpriteObject;->mCurrentAnimation:Lcom/dchoc/spriteobject/Animation;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/Animation;->hasTimeline()Z

    move-result v0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isFinishedAnimation()Z
    .locals 1

    iget v0, p0, Lcom/dchoc/spriteobject/SpriteObject;->mLoopCounter:I

    if-nez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isLooping()Z
    .locals 3

    const/4 v0, 0x1

    iget v1, p0, Lcom/dchoc/spriteobject/SpriteObject;->mLoopCounter:I

    const/4 v2, -0x1

    if-ne v1, v2, :cond_1

    :cond_0
    :goto_0
    return v0

    :cond_1
    iget v1, p0, Lcom/dchoc/spriteobject/SpriteObject;->mLoopCounter:I

    if-gt v1, v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isLoopingPreferenced()Z
    .locals 1

    iget-object v0, p0, Lcom/dchoc/spriteobject/SpriteObject;->mCurrentAnimation:Lcom/dchoc/spriteobject/Animation;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_0
    iget-object v0, p0, Lcom/dchoc/spriteobject/SpriteObject;->mCurrentAnimation:Lcom/dchoc/spriteobject/Animation;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/Animation;->isLoopingPreferenced()Z

    move-result v0

    goto :goto_0
.end method

.method public logicUpdate(I)V
    .locals 4

    const/4 v3, 0x0

    iget v0, p0, Lcom/dchoc/spriteobject/SpriteObject;->mLoopCounter:I

    if-nez v0, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    if-lez p1, :cond_2

    iget v0, p0, Lcom/dchoc/spriteobject/SpriteObject;->mAnimationSpeed:I

    mul-int/2addr p1, v0

    if-nez p1, :cond_2

    iget v0, p0, Lcom/dchoc/spriteobject/SpriteObject;->mAnimationSpeed:I

    if-lez v0, :cond_2

    const/4 p1, 0x1

    :cond_2
    iget-object v0, p0, Lcom/dchoc/spriteobject/SpriteObject;->mCurrentAnimation:Lcom/dchoc/spriteobject/Animation;

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/dchoc/spriteobject/SpriteObject;->mReversed:Z

    if-nez v0, :cond_8

    iget-object v0, p0, Lcom/dchoc/spriteobject/SpriteObject;->mCurrentAnimation:Lcom/dchoc/spriteobject/Animation;

    iget v1, p0, Lcom/dchoc/spriteobject/SpriteObject;->mCurrentFrameIndex:I

    invoke-virtual {v0, v1}, Lcom/dchoc/spriteobject/Animation;->getFrameDuration(I)I

    move-result v0

    iget v1, p0, Lcom/dchoc/spriteobject/SpriteObject;->mElapsedTime:I

    add-int/2addr v1, p1

    iput v1, p0, Lcom/dchoc/spriteobject/SpriteObject;->mElapsedTime:I

    iget v1, p0, Lcom/dchoc/spriteobject/SpriteObject;->mElapsedTime:I

    if-gez v1, :cond_3

    iget v1, p0, Lcom/dchoc/spriteobject/SpriteObject;->mElapsedTime:I

    const/high16 v2, -0x80000000

    sub-int/2addr v1, v2

    iput v1, p0, Lcom/dchoc/spriteobject/SpriteObject;->mElapsedTime:I

    :cond_3
    :goto_1
    iget v1, p0, Lcom/dchoc/spriteobject/SpriteObject;->mElapsedTime:I

    sget v2, Lcom/dchoc/spriteobject/SpriteObject;->TIME_ACCURACY:I

    shr-int/2addr v1, v2

    if-lt v1, v0, :cond_0

    sget v1, Lcom/dchoc/spriteobject/SpriteObject;->TIME_ACCURACY:I

    shl-int/2addr v0, v1

    iget v1, p0, Lcom/dchoc/spriteobject/SpriteObject;->mElapsedTime:I

    sub-int/2addr v1, v0

    iput v1, p0, Lcom/dchoc/spriteobject/SpriteObject;->mElapsedTime:I

    iget-boolean v1, p0, Lcom/dchoc/spriteobject/SpriteObject;->mForceEachFrame:Z

    if-eqz v1, :cond_4

    iput v3, p0, Lcom/dchoc/spriteobject/SpriteObject;->mElapsedTime:I

    :cond_4
    iget-object v1, p0, Lcom/dchoc/spriteobject/SpriteObject;->mCurrentAnimation:Lcom/dchoc/spriteobject/Animation;

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/Animation;->getFrameCount()I

    move-result v1

    iget v2, p0, Lcom/dchoc/spriteobject/SpriteObject;->mCurrentFrameIndex:I

    add-int/lit8 v2, v2, 0x1

    iput v2, p0, Lcom/dchoc/spriteobject/SpriteObject;->mCurrentFrameIndex:I

    iget v2, p0, Lcom/dchoc/spriteobject/SpriteObject;->mCurrentFrameIndex:I

    if-lt v2, v1, :cond_7

    iget v2, p0, Lcom/dchoc/spriteobject/SpriteObject;->mLoopCounter:I

    if-lez v2, :cond_5

    iget v2, p0, Lcom/dchoc/spriteobject/SpriteObject;->mLoopCounter:I

    add-int/lit8 v2, v2, -0x1

    iput v2, p0, Lcom/dchoc/spriteobject/SpriteObject;->mLoopCounter:I

    :cond_5
    iget v2, p0, Lcom/dchoc/spriteobject/SpriteObject;->mLoopCounter:I

    if-nez v2, :cond_6

    add-int/lit8 v1, v1, -0x1

    iput v1, p0, Lcom/dchoc/spriteobject/SpriteObject;->mCurrentFrameIndex:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lcom/dchoc/spriteobject/SpriteObject;->mElapsedTime:I

    goto :goto_0

    :cond_6
    iput v3, p0, Lcom/dchoc/spriteobject/SpriteObject;->mCurrentFrameIndex:I

    iget v0, p0, Lcom/dchoc/spriteobject/SpriteObject;->mLoopedCount:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/dchoc/spriteobject/SpriteObject;->mLoopedCount:I

    :cond_7
    iget-object v0, p0, Lcom/dchoc/spriteobject/SpriteObject;->mCurrentAnimation:Lcom/dchoc/spriteobject/Animation;

    iget v1, p0, Lcom/dchoc/spriteobject/SpriteObject;->mCurrentFrameIndex:I

    invoke-virtual {v0, v1}, Lcom/dchoc/spriteobject/Animation;->getFrameDuration(I)I

    move-result v0

    sget v1, Lcom/dchoc/spriteobject/SpriteObject;->TIME_ACCURACY:I

    shl-int v1, v0, v1

    goto :goto_1

    :cond_8
    iget v0, p0, Lcom/dchoc/spriteobject/SpriteObject;->mElapsedTime:I

    sub-int/2addr v0, p1

    iput v0, p0, Lcom/dchoc/spriteobject/SpriteObject;->mElapsedTime:I

    :cond_9
    :goto_2
    iget v0, p0, Lcom/dchoc/spriteobject/SpriteObject;->mElapsedTime:I

    if-gez v0, :cond_0

    iget v0, p0, Lcom/dchoc/spriteobject/SpriteObject;->mCurrentFrameIndex:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lcom/dchoc/spriteobject/SpriteObject;->mCurrentFrameIndex:I

    iget v0, p0, Lcom/dchoc/spriteobject/SpriteObject;->mCurrentFrameIndex:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_c

    iget v0, p0, Lcom/dchoc/spriteobject/SpriteObject;->mLoopCounter:I

    if-lez v0, :cond_a

    iget v0, p0, Lcom/dchoc/spriteobject/SpriteObject;->mLoopCounter:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lcom/dchoc/spriteobject/SpriteObject;->mLoopCounter:I

    :cond_a
    iget v0, p0, Lcom/dchoc/spriteobject/SpriteObject;->mLoopCounter:I

    if-nez v0, :cond_b

    iput v3, p0, Lcom/dchoc/spriteobject/SpriteObject;->mCurrentFrameIndex:I

    iput v3, p0, Lcom/dchoc/spriteobject/SpriteObject;->mElapsedTime:I

    goto/16 :goto_0

    :cond_b
    iget-object v0, p0, Lcom/dchoc/spriteobject/SpriteObject;->mCurrentAnimation:Lcom/dchoc/spriteobject/Animation;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/Animation;->getFrameCount()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lcom/dchoc/spriteobject/SpriteObject;->mCurrentFrameIndex:I

    iget v0, p0, Lcom/dchoc/spriteobject/SpriteObject;->mLoopedCount:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/dchoc/spriteobject/SpriteObject;->mLoopedCount:I

    :cond_c
    iget-object v0, p0, Lcom/dchoc/spriteobject/SpriteObject;->mCurrentAnimation:Lcom/dchoc/spriteobject/Animation;

    iget v1, p0, Lcom/dchoc/spriteobject/SpriteObject;->mCurrentFrameIndex:I

    invoke-virtual {v0, v1}, Lcom/dchoc/spriteobject/Animation;->getFrameDuration(I)I

    move-result v0

    const v1, 0x7fffffff

    if-eq v0, v1, :cond_d

    sget v1, Lcom/dchoc/spriteobject/SpriteObject;->TIME_ACCURACY:I

    shl-int/2addr v0, v1

    :cond_d
    iget v1, p0, Lcom/dchoc/spriteobject/SpriteObject;->mElapsedTime:I

    add-int/2addr v1, v0

    iput v1, p0, Lcom/dchoc/spriteobject/SpriteObject;->mElapsedTime:I

    iget-boolean v1, p0, Lcom/dchoc/spriteobject/SpriteObject;->mForceEachFrame:Z

    if-eqz v1, :cond_9

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lcom/dchoc/spriteobject/SpriteObject;->mElapsedTime:I

    goto :goto_2
.end method

.method public setAnimation(IIZ)V
    .locals 1

    iget-object v0, p0, Lcom/dchoc/spriteobject/SpriteObject;->mAnimations:[Lcom/dchoc/spriteobject/Animation;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/spriteobject/SpriteObject;->mAnimations:[Lcom/dchoc/spriteobject/Animation;

    aget-object v0, v0, p1

    iput-object v0, p0, Lcom/dchoc/spriteobject/SpriteObject;->mCurrentAnimation:Lcom/dchoc/spriteobject/Animation;

    :cond_0
    iput p2, p0, Lcom/dchoc/spriteobject/SpriteObject;->mLoopCount:I

    iput-boolean p3, p0, Lcom/dchoc/spriteobject/SpriteObject;->mForceEachFrame:Z

    iget-boolean v0, p0, Lcom/dchoc/spriteobject/SpriteObject;->mReversed:Z

    if-nez v0, :cond_1

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/dchoc/spriteobject/SpriteObject;->setAnimationFrame(I)V

    :goto_0
    return-void

    :cond_1
    invoke-virtual {p0}, Lcom/dchoc/spriteobject/SpriteObject;->getFrameCount()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p0, v0}, Lcom/dchoc/spriteobject/SpriteObject;->setAnimationFrame(I)V

    goto :goto_0
.end method

.method public setAnimationFrame(I)V
    .locals 3

    const/4 v2, 0x0

    iput p1, p0, Lcom/dchoc/spriteobject/SpriteObject;->mCurrentFrameIndex:I

    iput v2, p0, Lcom/dchoc/spriteobject/SpriteObject;->mLoopedCount:I

    iget v0, p0, Lcom/dchoc/spriteobject/SpriteObject;->mLoopCount:I

    const/4 v1, -0x2

    if-ne v0, v1, :cond_1

    invoke-virtual {p0}, Lcom/dchoc/spriteobject/SpriteObject;->isLoopingPreferenced()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, -0x1

    iput v0, p0, Lcom/dchoc/spriteobject/SpriteObject;->mLoopCounter:I

    :goto_0
    iget-boolean v0, p0, Lcom/dchoc/spriteobject/SpriteObject;->mReversed:Z

    if-nez v0, :cond_2

    iput v2, p0, Lcom/dchoc/spriteobject/SpriteObject;->mElapsedTime:I

    :goto_1
    return-void

    :cond_0
    const/4 v0, 0x1

    iput v0, p0, Lcom/dchoc/spriteobject/SpriteObject;->mLoopCounter:I

    goto :goto_0

    :cond_1
    iget v0, p0, Lcom/dchoc/spriteobject/SpriteObject;->mLoopCount:I

    iput v0, p0, Lcom/dchoc/spriteobject/SpriteObject;->mLoopCounter:I

    goto :goto_0

    :cond_2
    iget-object v0, p0, Lcom/dchoc/spriteobject/SpriteObject;->mCurrentAnimation:Lcom/dchoc/spriteobject/Animation;

    invoke-virtual {v0, p1}, Lcom/dchoc/spriteobject/Animation;->getFrameDuration(I)I

    move-result v0

    sget v1, Lcom/dchoc/spriteobject/SpriteObject;->TIME_ACCURACY:I

    shl-int/2addr v0, v1

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lcom/dchoc/spriteobject/SpriteObject;->mElapsedTime:I

    goto :goto_1
.end method

.method public setAnimationSpeed(I)V
    .locals 0

    iput p1, p0, Lcom/dchoc/spriteobject/SpriteObject;->mAnimationSpeed:I

    return-void
.end method

.method public setElapsedTime(I)V
    .locals 6

    const/4 v5, 0x0

    if-gez p1, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    invoke-virtual {p0}, Lcom/dchoc/spriteobject/SpriteObject;->getAnimationLength()I

    move-result v0

    if-nez v0, :cond_2

    const/4 v0, 0x1

    :cond_2
    invoke-virtual {p0}, Lcom/dchoc/spriteobject/SpriteObject;->isLooping()Z

    move-result v2

    if-eqz v2, :cond_3

    rem-int v1, p1, v0

    :goto_1
    invoke-virtual {p0, v5}, Lcom/dchoc/spriteobject/SpriteObject;->setAnimationFrame(I)V

    iget-boolean v3, p0, Lcom/dchoc/spriteobject/SpriteObject;->mForceEachFrame:Z

    iget v4, p0, Lcom/dchoc/spriteobject/SpriteObject;->mAnimationSpeed:I

    iput-boolean v5, p0, Lcom/dchoc/spriteobject/SpriteObject;->mForceEachFrame:Z

    sget v5, Lcom/dchoc/spriteobject/SpriteObject;->ANIMATION_SPEED_X1:I

    iput v5, p0, Lcom/dchoc/spriteobject/SpriteObject;->mAnimationSpeed:I

    invoke-virtual {p0, v1}, Lcom/dchoc/spriteobject/SpriteObject;->logicUpdate(I)V

    iput v4, p0, Lcom/dchoc/spriteobject/SpriteObject;->mAnimationSpeed:I

    iput-boolean v3, p0, Lcom/dchoc/spriteobject/SpriteObject;->mForceEachFrame:Z

    if-eqz v2, :cond_0

    div-int v0, p1, v0

    iput v0, p0, Lcom/dchoc/spriteobject/SpriteObject;->mLoopedCount:I

    goto :goto_0

    :cond_3
    if-le p1, v0, :cond_4

    move v1, v0

    goto :goto_1

    :cond_4
    move v1, p1

    goto :goto_1
.end method

.method public setLooping(I)V
    .locals 3

    invoke-virtual {p0}, Lcom/dchoc/spriteobject/SpriteObject;->getElapsedTime()I

    move-result v0

    invoke-virtual {p0}, Lcom/dchoc/spriteobject/SpriteObject;->getCurrentAnimationIndex()I

    move-result v1

    iget-boolean v2, p0, Lcom/dchoc/spriteobject/SpriteObject;->mForceEachFrame:Z

    invoke-virtual {p0, v1, p1, v2}, Lcom/dchoc/spriteobject/SpriteObject;->setAnimation(IIZ)V

    invoke-virtual {p0, v0}, Lcom/dchoc/spriteobject/SpriteObject;->setElapsedTime(I)V

    return-void
.end method

.method public setReversedPlayback(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/dchoc/spriteobject/SpriteObject;->mReversed:Z

    return-void
.end method
