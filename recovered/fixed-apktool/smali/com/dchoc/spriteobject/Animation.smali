.class public Lcom/dchoc/spriteobject/Animation;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/dchoc/spriteobject/ServerAssetListener;


# static fields
.field public static final ALIGNMENT_BOTTOM:I = 0x8

.field public static final ALIGNMENT_HCENTER:I = 0x10

.field public static final ALIGNMENT_LEFT:I = 0x2

.field public static final ALIGNMENT_RIGHT:I = 0x20

.field public static final ALIGNMENT_TOP:I = 0x1

.field public static final ALIGNMENT_VCENTER:I = 0x4

.field private static final INT_ARRAY_SIZE_1:[I

.field private static final MAX_DURATION_FOR_FRAME:[I

.field private static smEmptyFrame:[Lcom/dchoc/spriteobject/AnimationFrame;


# instance fields
.field private mAlignment:I

.field private mAnimationDuration:I

.field private mBundleDependencies:[I

.field private mContinuousNestedAnimations:Z

.field private mCustomScale:Z

.field private mCustomScaleValue:F

.field private mDebugRid:I

.field private mFrame:[Lcom/dchoc/spriteobject/AnimationFrame;

.field private mFrameBufferCaching:Z

.field private mFrameDuration:[I

.field private mFrameReference:[I

.field private mFrameStartTime:[I

.field private mGfxProfile:I

.field private mHDAnimation:Lcom/dchoc/spriteobject/Animation;

.field private mHDRid:I

.field private mHeight:I

.field private mLoopPreference:Z

.field private mResourceID:I

.field private mSwapAnimation:Z

.field private mTimeline:[Lcom/dchoc/spriteobject/TimelineChannel;

.field private mTimelineHeight:I

.field private mTimelineWidth:I

.field private mTimelineX:I

.field private mTimelineY:I

.field private mWidth:I

.field private mX:I

.field private mY:I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    const/4 v1, 0x1

    new-array v0, v1, [I

    sput-object v0, Lcom/dchoc/spriteobject/Animation;->INT_ARRAY_SIZE_1:[I

    new-array v0, v1, [I

    const/4 v1, 0x0

    const v2, 0x7fffffff

    aput v2, v0, v1

    sput-object v0, Lcom/dchoc/spriteobject/Animation;->MAX_DURATION_FOR_FRAME:[I

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const v0, 0x7fffffff

    iput v0, p0, Lcom/dchoc/spriteobject/Animation;->mAnimationDuration:I

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/dchoc/spriteobject/Animation;->mFrameBufferCaching:Z

    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/dchoc/spriteobject/Animation;->mCustomScaleValue:F

    const/4 v0, -0x1

    iput v0, p0, Lcom/dchoc/spriteobject/Animation;->mHDRid:I

    const/16 v0, 0xa

    new-array v0, v0, [I

    iput-object v0, p0, Lcom/dchoc/spriteobject/Animation;->mBundleDependencies:[I

    return-void
.end method

.method public constructor <init>(IZI)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const v0, 0x7fffffff

    iput v0, p0, Lcom/dchoc/spriteobject/Animation;->mAnimationDuration:I

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/dchoc/spriteobject/Animation;->mFrameBufferCaching:Z

    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/dchoc/spriteobject/Animation;->mCustomScaleValue:F

    const/4 v0, -0x1

    iput v0, p0, Lcom/dchoc/spriteobject/Animation;->mHDRid:I

    const/16 v0, 0xa

    new-array v0, v0, [I

    iput-object v0, p0, Lcom/dchoc/spriteobject/Animation;->mBundleDependencies:[I

    const/4 v0, 0x1

    invoke-direct {p0, p1, p2, p3, v0}, Lcom/dchoc/spriteobject/Animation;->createAnimation(IZIZ)V

    return-void
.end method

.method public constructor <init>(IZIZ)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const v0, 0x7fffffff

    iput v0, p0, Lcom/dchoc/spriteobject/Animation;->mAnimationDuration:I

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/dchoc/spriteobject/Animation;->mFrameBufferCaching:Z

    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/dchoc/spriteobject/Animation;->mCustomScaleValue:F

    const/4 v0, -0x1

    iput v0, p0, Lcom/dchoc/spriteobject/Animation;->mHDRid:I

    const/16 v0, 0xa

    new-array v0, v0, [I

    iput-object v0, p0, Lcom/dchoc/spriteobject/Animation;->mBundleDependencies:[I

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/dchoc/spriteobject/Animation;->createAnimation(IZIZ)V

    return-void
.end method

.method private createAnimation(IZIZ)V
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    invoke-static {v0}, Lcom/dchoc/idead/Profiler;->startTimer(I)V

    iput p3, p0, Lcom/dchoc/spriteobject/Animation;->mGfxProfile:I

    const/4 v0, -0x1

    if-ne p1, v0, :cond_0

    invoke-direct {p0}, Lcom/dchoc/spriteobject/Animation;->createEmptyAnimation()V

    const/4 v0, 0x0

    invoke-static {v0}, Lcom/dchoc/idead/Profiler;->stopTimer(I)V

    :goto_0
    return-void

    :cond_0
    if-eqz p2, :cond_2

    :goto_1
    invoke-static {p1}, Lcom/dchoc/toolkit/Toolkit;->getResourceByteArray(I)Lcom/dchoc/toolkit/DChocByteArray;

    move-result-object v5

    const/4 v0, 0x0

    invoke-interface {v5}, Lcom/dchoc/toolkit/IByteArray;->readByte()B

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_1

    const/4 v0, 0x1

    :cond_1
    const/4 v3, -0x1

    const/4 v2, -0x1

    const/4 v1, -0x1

    const/4 v4, 0x0

    if-eqz v0, :cond_f

    invoke-interface {v5}, Lcom/dchoc/toolkit/IByteArray;->readInt()I

    move-result v7

    const/4 v0, 0x0

    move v6, v0

    move v0, v1

    :goto_2
    if-ge v6, v7, :cond_3

    invoke-interface {v5}, Lcom/dchoc/toolkit/IByteArray;->readInt()I

    move-result v8

    invoke-interface {v5}, Lcom/dchoc/toolkit/IByteArray;->readInt()I

    move-result v1

    packed-switch v8, :pswitch_data_0

    move v1, v2

    move v2, v3

    :goto_3
    add-int/lit8 v3, v6, 0x1

    move v6, v3

    move v3, v2

    move v2, v1

    goto :goto_2

    :cond_2
    invoke-static {}, Lcom/dchoc/spriteobject/DavinciUtilities;->resetLoading()V

    goto :goto_1

    :pswitch_0
    move v9, v2

    move v2, v1

    move v1, v9

    goto :goto_3

    :pswitch_1
    move v2, v3

    goto :goto_3

    :pswitch_2
    move v0, v1

    move v1, v2

    move v2, v3

    goto :goto_3

    :cond_3
    iput v0, p0, Lcom/dchoc/spriteobject/Animation;->mHDRid:I

    invoke-static {}, Lcom/dchoc/iphonewrappers/DeviceWrapper;->isVGA()Z

    move-result v1

    if-eqz v1, :cond_5

    const/4 v0, -0x1

    if-ne v2, v0, :cond_4

    move v0, v4

    move v2, v3

    :goto_4
    invoke-static {v2}, Lcom/dchoc/toolkit/Toolkit;->getResourceByteArray(I)Lcom/dchoc/toolkit/DChocByteArray;

    move-result-object v1

    invoke-interface {v1}, Lcom/dchoc/toolkit/IByteArray;->readByte()B

    :goto_5
    invoke-interface {v1}, Lcom/dchoc/toolkit/IByteArray;->readInt()I

    move-result v5

    const/4 v4, 0x0

    :goto_6
    iget-object v6, p0, Lcom/dchoc/spriteobject/Animation;->mBundleDependencies:[I

    array-length v6, v6

    if-ge v4, v6, :cond_9

    iget-object v6, p0, Lcom/dchoc/spriteobject/Animation;->mBundleDependencies:[I

    const/4 v7, -0x1

    aput v7, v6, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_6

    :cond_4
    move v0, v4

    goto :goto_4

    :cond_5
    const/4 v1, 0x1

    if-eq p3, v1, :cond_6

    invoke-static {}, Lcom/dchoc/iphonewrappers/DeviceWrapper;->useHDGraphics()Z

    move-result v1

    if-nez v1, :cond_8

    const/4 v1, 0x2

    if-eq p3, v1, :cond_8

    :cond_6
    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v0

    const/16 v1, 0x1e0

    if-gt v0, v1, :cond_e

    const v0, 0x13dbb

    if-eq v3, v0, :cond_7

    const v0, 0x13dbf

    if-eq v3, v0, :cond_7

    const v0, 0x13db7

    if-eq v3, v0, :cond_7

    const v0, 0x13dab

    if-eq v3, v0, :cond_7

    const v0, 0x13daf

    if-eq v3, v0, :cond_7

    const v0, 0x13db3

    if-eq v3, v0, :cond_7

    const v0, 0x13da7

    if-eq v3, v0, :cond_7

    const v0, 0x13d9f

    if-eq v3, v0, :cond_7

    const v0, 0x13da3

    if-eq v3, v0, :cond_7

    const v0, 0x13d9b

    if-eq v3, v0, :cond_7

    const v0, 0x10016

    if-eq v3, v0, :cond_7

    const v0, 0x10017

    if-ne v3, v0, :cond_e

    :cond_7
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/dchoc/spriteobject/Animation;->mCustomScale:Z

    const v0, 0x3f19999a    # 0.6f

    iput v0, p0, Lcom/dchoc/spriteobject/Animation;->mCustomScaleValue:F

    move v0, v4

    move v2, v3

    goto :goto_4

    :cond_8
    const/4 v1, 0x1

    const/4 v2, -0x1

    if-ne v0, v2, :cond_d

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/dchoc/spriteobject/Animation;->mCustomScale:Z

    const/high16 v0, 0x40000000    # 2.0f

    iput v0, p0, Lcom/dchoc/spriteobject/Animation;->mCustomScaleValue:F

    move v0, v1

    move v2, v3

    goto/16 :goto_4

    :cond_9
    invoke-static {v5}, Lcom/dchoc/spriteobject/DavinciUtilities;->getBundleState(I)I

    move-result v4

    if-nez v4, :cond_c

    if-eqz p4, :cond_b

    invoke-virtual {p0, v5}, Lcom/dchoc/spriteobject/Animation;->addAsBundleListener(I)V

    :goto_7
    invoke-static {v3}, Lcom/dchoc/toolkit/Toolkit;->getResourceByteArray(I)Lcom/dchoc/toolkit/DChocByteArray;

    move-result-object v1

    invoke-interface {v1}, Lcom/dchoc/toolkit/IByteArray;->readByte()B

    invoke-interface {v1}, Lcom/dchoc/toolkit/IByteArray;->readInt()I

    if-eqz v0, :cond_a

    const v0, 0x13dbb

    if-eq v3, v0, :cond_a

    const v0, 0x13dbf

    if-eq v3, v0, :cond_a

    const v0, 0x13db7

    if-eq v3, v0, :cond_a

    const v0, 0x13dab

    if-eq v3, v0, :cond_a

    const v0, 0x13daf

    if-eq v3, v0, :cond_a

    const v0, 0x13db3

    if-eq v3, v0, :cond_a

    const v0, 0x13da7

    if-eq v3, v0, :cond_a

    const v0, 0x13d9f

    if-eq v3, v0, :cond_a

    const v0, 0x13da3

    if-eq v3, v0, :cond_a

    const v0, 0x13d9b

    if-eq v3, v0, :cond_a

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/dchoc/spriteobject/Animation;->mCustomScale:Z

    const/high16 v0, 0x40000000    # 2.0f

    iput v0, p0, Lcom/dchoc/spriteobject/Animation;->mCustomScaleValue:F

    :cond_a
    :goto_8
    invoke-direct {p0, v1, p2, v3}, Lcom/dchoc/spriteobject/Animation;->initAnimation(Lcom/dchoc/toolkit/IByteArray;ZI)Z

    const/4 v0, 0x0

    invoke-static {v0}, Lcom/dchoc/idead/Profiler;->stopTimer(I)V

    goto/16 :goto_0

    :cond_b
    const/4 v1, 0x0

    invoke-static {v5, v1}, Lcom/dchoc/spriteobject/ServerAssetLoader;->requestBundle(ILcom/dchoc/spriteobject/ServerAssetListener;)Z

    goto :goto_7

    :cond_c
    move v3, v2

    goto :goto_8

    :cond_d
    move v2, v0

    move v0, v1

    goto/16 :goto_4

    :cond_e
    move v0, v4

    move v2, v3

    goto/16 :goto_4

    :cond_f
    move v0, v4

    move v2, p1

    move-object v1, v5

    goto/16 :goto_5

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
        :pswitch_2
    .end packed-switch
.end method

.method private createEmptyAnimation()V
    .locals 4

    const/4 v3, 0x1

    sget-object v0, Lcom/dchoc/spriteobject/Animation;->smEmptyFrame:[Lcom/dchoc/spriteobject/AnimationFrame;

    if-nez v0, :cond_0

    new-array v0, v3, [Lcom/dchoc/spriteobject/AnimationFrame;

    sput-object v0, Lcom/dchoc/spriteobject/Animation;->smEmptyFrame:[Lcom/dchoc/spriteobject/AnimationFrame;

    sget-object v0, Lcom/dchoc/spriteobject/Animation;->smEmptyFrame:[Lcom/dchoc/spriteobject/AnimationFrame;

    const/4 v1, 0x0

    new-instance v2, Lcom/dchoc/spriteobject/AnimationFrame;

    invoke-direct {v2, v3, p0}, Lcom/dchoc/spriteobject/AnimationFrame;-><init>(ZLcom/dchoc/spriteobject/Animation;)V

    aput-object v2, v0, v1

    :cond_0
    sget-object v0, Lcom/dchoc/spriteobject/Animation;->smEmptyFrame:[Lcom/dchoc/spriteobject/AnimationFrame;

    iput-object v0, p0, Lcom/dchoc/spriteobject/Animation;->mFrame:[Lcom/dchoc/spriteobject/AnimationFrame;

    sget-object v0, Lcom/dchoc/spriteobject/Animation;->MAX_DURATION_FOR_FRAME:[I

    iput-object v0, p0, Lcom/dchoc/spriteobject/Animation;->mFrameDuration:[I

    sget-object v0, Lcom/dchoc/spriteobject/Animation;->INT_ARRAY_SIZE_1:[I

    iput-object v0, p0, Lcom/dchoc/spriteobject/Animation;->mFrameReference:[I

    sget-object v0, Lcom/dchoc/spriteobject/Animation;->INT_ARRAY_SIZE_1:[I

    iput-object v0, p0, Lcom/dchoc/spriteobject/Animation;->mFrameStartTime:[I

    return-void
.end method

.method private initAnimation(Lcom/dchoc/toolkit/IByteArray;ZI)Z
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v10, 0x6

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-interface {p1}, Lcom/dchoc/toolkit/IByteArray;->readUnsignedByte()I

    move-result v0

    and-int/lit8 v3, v0, 0x1

    if-nez v3, :cond_3

    move v7, v1

    :goto_0
    and-int/lit8 v0, v0, 0x2

    if-nez v0, :cond_4

    move v0, v1

    :goto_1
    invoke-interface {p1}, Lcom/dchoc/toolkit/IByteArray;->readUnsignedByte()I

    move-result v8

    new-array v3, v8, [I

    iput-object v3, p0, Lcom/dchoc/spriteobject/Animation;->mFrameDuration:[I

    new-array v3, v8, [I

    iput-object v3, p0, Lcom/dchoc/spriteobject/Animation;->mFrameStartTime:[I

    if-le v8, v1, :cond_0

    new-array v3, v8, [I

    iput-object v3, p0, Lcom/dchoc/spriteobject/Animation;->mFrameReference:[I

    :cond_0
    new-array v3, v8, [Lcom/dchoc/spriteobject/AnimationFrame;

    iput-object v3, p0, Lcom/dchoc/spriteobject/Animation;->mFrame:[Lcom/dchoc/spriteobject/AnimationFrame;

    invoke-interface {p1}, Lcom/dchoc/toolkit/IByteArray;->readBoolean()Z

    move-result v3

    iput-boolean v3, p0, Lcom/dchoc/spriteobject/Animation;->mLoopPreference:Z

    invoke-interface {p1}, Lcom/dchoc/toolkit/IByteArray;->readBoolean()Z

    move-result v3

    iput-boolean v3, p0, Lcom/dchoc/spriteobject/Animation;->mContinuousNestedAnimations:Z

    if-eqz v7, :cond_5

    invoke-interface {p1}, Lcom/dchoc/toolkit/IByteArray;->readByte()B

    move-result v3

    iput v3, p0, Lcom/dchoc/spriteobject/Animation;->mX:I

    invoke-interface {p1}, Lcom/dchoc/toolkit/IByteArray;->readByte()B

    move-result v3

    iput v3, p0, Lcom/dchoc/spriteobject/Animation;->mY:I

    invoke-interface {p1}, Lcom/dchoc/toolkit/IByteArray;->readUnsignedByte()I

    move-result v3

    iput v3, p0, Lcom/dchoc/spriteobject/Animation;->mWidth:I

    invoke-interface {p1}, Lcom/dchoc/toolkit/IByteArray;->readUnsignedByte()I

    move-result v3

    iput v3, p0, Lcom/dchoc/spriteobject/Animation;->mHeight:I

    :goto_2
    invoke-interface {p1}, Lcom/dchoc/toolkit/IByteArray;->readUnsignedByte()I

    move-result v3

    iput v3, p0, Lcom/dchoc/spriteobject/Animation;->mAlignment:I

    move v3, v2

    :goto_3
    if-ge v3, v8, :cond_6

    invoke-interface {p1}, Lcom/dchoc/toolkit/IByteArray;->readUnsignedByte()I

    move-result v4

    if-le v8, v1, :cond_1

    iget-object v5, p0, Lcom/dchoc/spriteobject/Animation;->mFrameReference:[I

    aput v4, v5, v3

    :cond_1
    invoke-virtual {p0, v3}, Lcom/dchoc/spriteobject/Animation;->isFrameReference(I)Z

    move-result v4

    if-nez v4, :cond_2

    iget-object v4, p0, Lcom/dchoc/spriteobject/Animation;->mFrame:[Lcom/dchoc/spriteobject/AnimationFrame;

    new-instance v5, Lcom/dchoc/spriteobject/AnimationFrame;

    invoke-direct {v5, v2, p0}, Lcom/dchoc/spriteobject/AnimationFrame;-><init>(ZLcom/dchoc/spriteobject/Animation;)V

    aput-object v5, v4, v3

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_3

    :cond_3
    move v7, v2

    goto :goto_0

    :cond_4
    move v0, v2

    goto :goto_1

    :cond_5
    invoke-interface {p1}, Lcom/dchoc/toolkit/IByteArray;->readShort()S

    move-result v3

    iput v3, p0, Lcom/dchoc/spriteobject/Animation;->mX:I

    invoke-interface {p1}, Lcom/dchoc/toolkit/IByteArray;->readShort()S

    move-result v3

    iput v3, p0, Lcom/dchoc/spriteobject/Animation;->mY:I

    invoke-interface {p1}, Lcom/dchoc/toolkit/IByteArray;->readShort()S

    move-result v3

    iput v3, p0, Lcom/dchoc/spriteobject/Animation;->mWidth:I

    invoke-interface {p1}, Lcom/dchoc/toolkit/IByteArray;->readShort()S

    move-result v3

    iput v3, p0, Lcom/dchoc/spriteobject/Animation;->mHeight:I

    goto :goto_2

    :cond_6
    move v5, v2

    move v6, v2

    move v4, v2

    :goto_4
    if-ge v5, v8, :cond_9

    if-eqz v0, :cond_8

    invoke-interface {p1}, Lcom/dchoc/toolkit/IByteArray;->readUnsignedByte()I

    move-result v3

    :goto_5
    if-nez v3, :cond_7

    const v3, 0x7fffffff

    move v4, v1

    :cond_7
    iget-object v9, p0, Lcom/dchoc/spriteobject/Animation;->mFrameDuration:[I

    aput v3, v9, v5

    iget-object v9, p0, Lcom/dchoc/spriteobject/Animation;->mFrameStartTime:[I

    aput v6, v9, v5

    add-int/2addr v6, v3

    add-int/lit8 v3, v5, 0x1

    move v5, v3

    goto :goto_4

    :cond_8
    invoke-interface {p1}, Lcom/dchoc/toolkit/IByteArray;->readShort()S

    move-result v3

    const v9, 0xffff

    and-int/2addr v3, v9

    goto :goto_5

    :cond_9
    if-nez v4, :cond_a

    if-lez v8, :cond_b

    iget-object v0, p0, Lcom/dchoc/spriteobject/Animation;->mFrameStartTime:[I

    add-int/lit8 v3, v8, -0x1

    aget v0, v0, v3

    iget-object v3, p0, Lcom/dchoc/spriteobject/Animation;->mFrameDuration:[I

    add-int/lit8 v4, v8, -0x1

    aget v3, v3, v4

    add-int/2addr v0, v3

    iput v0, p0, Lcom/dchoc/spriteobject/Animation;->mAnimationDuration:I

    :cond_a
    :goto_6
    invoke-interface {p1}, Lcom/dchoc/toolkit/IByteArray;->readBoolean()Z

    move-result v0

    iget v3, p0, Lcom/dchoc/spriteobject/Animation;->mX:I

    iput v3, p0, Lcom/dchoc/spriteobject/Animation;->mTimelineX:I

    iget v3, p0, Lcom/dchoc/spriteobject/Animation;->mY:I

    iput v3, p0, Lcom/dchoc/spriteobject/Animation;->mTimelineY:I

    iget v3, p0, Lcom/dchoc/spriteobject/Animation;->mWidth:I

    iput v3, p0, Lcom/dchoc/spriteobject/Animation;->mTimelineWidth:I

    iget v3, p0, Lcom/dchoc/spriteobject/Animation;->mHeight:I

    iput v3, p0, Lcom/dchoc/spriteobject/Animation;->mTimelineHeight:I

    if-eqz v0, :cond_d

    if-eqz v7, :cond_c

    invoke-interface {p1}, Lcom/dchoc/toolkit/IByteArray;->readByte()B

    move-result v0

    iput v0, p0, Lcom/dchoc/spriteobject/Animation;->mTimelineX:I

    invoke-interface {p1}, Lcom/dchoc/toolkit/IByteArray;->readByte()B

    move-result v0

    iput v0, p0, Lcom/dchoc/spriteobject/Animation;->mTimelineY:I

    invoke-interface {p1}, Lcom/dchoc/toolkit/IByteArray;->readUnsignedByte()I

    move-result v0

    iput v0, p0, Lcom/dchoc/spriteobject/Animation;->mTimelineWidth:I

    invoke-interface {p1}, Lcom/dchoc/toolkit/IByteArray;->readUnsignedByte()I

    move-result v0

    iput v0, p0, Lcom/dchoc/spriteobject/Animation;->mTimelineHeight:I

    :goto_7
    new-array v0, v10, [Lcom/dchoc/spriteobject/TimelineChannel;

    iput-object v0, p0, Lcom/dchoc/spriteobject/Animation;->mTimeline:[Lcom/dchoc/spriteobject/TimelineChannel;

    move v0, v2

    :goto_8
    if-ge v0, v10, :cond_d

    iget-object v3, p0, Lcom/dchoc/spriteobject/Animation;->mTimeline:[Lcom/dchoc/spriteobject/TimelineChannel;

    new-instance v4, Lcom/dchoc/spriteobject/TimelineChannel;

    invoke-virtual {p0}, Lcom/dchoc/spriteobject/Animation;->getDuration()I

    move-result v5

    invoke-direct {v4, v0, v5}, Lcom/dchoc/spriteobject/TimelineChannel;-><init>(II)V

    aput-object v4, v3, v0

    iget-object v3, p0, Lcom/dchoc/spriteobject/Animation;->mTimeline:[Lcom/dchoc/spriteobject/TimelineChannel;

    aget-object v3, v3, v0

    invoke-virtual {v3, p1, v7}, Lcom/dchoc/spriteobject/TimelineChannel;->load(Lcom/dchoc/toolkit/IByteArray;Z)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_8

    :cond_b
    iput v2, p0, Lcom/dchoc/spriteobject/Animation;->mAnimationDuration:I

    goto :goto_6

    :cond_c
    invoke-interface {p1}, Lcom/dchoc/toolkit/IByteArray;->readShort()S

    move-result v0

    iput v0, p0, Lcom/dchoc/spriteobject/Animation;->mTimelineX:I

    invoke-interface {p1}, Lcom/dchoc/toolkit/IByteArray;->readShort()S

    move-result v0

    iput v0, p0, Lcom/dchoc/spriteobject/Animation;->mTimelineY:I

    invoke-interface {p1}, Lcom/dchoc/toolkit/IByteArray;->readShort()S

    move-result v0

    iput v0, p0, Lcom/dchoc/spriteobject/Animation;->mTimelineWidth:I

    invoke-interface {p1}, Lcom/dchoc/toolkit/IByteArray;->readShort()S

    move-result v0

    iput v0, p0, Lcom/dchoc/spriteobject/Animation;->mTimelineHeight:I

    goto :goto_7

    :cond_d
    move v3, v2

    move v0, v1

    :goto_9
    if-ge v3, v8, :cond_f

    invoke-virtual {p0, v3}, Lcom/dchoc/spriteobject/Animation;->isFrameReference(I)Z

    move-result v4

    if-nez v4, :cond_e

    iget-object v4, p0, Lcom/dchoc/spriteobject/Animation;->mFrame:[Lcom/dchoc/spriteobject/AnimationFrame;

    aget-object v4, v4, v3

    invoke-virtual {v4, p3}, Lcom/dchoc/spriteobject/AnimationFrame;->setParentAnimRid(I)V

    iget-object v4, p0, Lcom/dchoc/spriteobject/Animation;->mFrame:[Lcom/dchoc/spriteobject/AnimationFrame;

    aget-object v4, v4, v3

    iget v5, p0, Lcom/dchoc/spriteobject/Animation;->mCustomScaleValue:F

    invoke-virtual {v4, p1, v7, p2, v5}, Lcom/dchoc/spriteobject/AnimationFrame;->loadFrameData(Lcom/dchoc/toolkit/IByteArray;ZZF)Z

    move-result v4

    if-nez v4, :cond_e

    move v0, v2

    :cond_e
    add-int/lit8 v3, v3, 0x1

    goto :goto_9

    :cond_f
    if-le v8, v1, :cond_11

    :goto_a
    if-ge v2, v8, :cond_11

    iget-object v1, p0, Lcom/dchoc/spriteobject/Animation;->mFrameReference:[I

    aget v1, v1, v2

    invoke-virtual {p0, v2}, Lcom/dchoc/spriteobject/Animation;->isFrameReference(I)Z

    move-result v3

    if-eqz v3, :cond_10

    iget-object v3, p0, Lcom/dchoc/spriteobject/Animation;->mFrame:[Lcom/dchoc/spriteobject/AnimationFrame;

    iget-object v4, p0, Lcom/dchoc/spriteobject/Animation;->mFrame:[Lcom/dchoc/spriteobject/AnimationFrame;

    aget-object v1, v4, v1

    aput-object v1, v3, v2

    :cond_10
    add-int/lit8 v2, v2, 0x1

    goto :goto_a

    :cond_11
    return v0
.end method

.method private swapToHD(Lcom/dchoc/spriteobject/Animation;)V
    .locals 5

    const/4 v0, 0x0

    iget-object v1, p1, Lcom/dchoc/spriteobject/Animation;->mFrameDuration:[I

    iput-object v1, p0, Lcom/dchoc/spriteobject/Animation;->mFrameDuration:[I

    iget-object v1, p1, Lcom/dchoc/spriteobject/Animation;->mFrameStartTime:[I

    iput-object v1, p0, Lcom/dchoc/spriteobject/Animation;->mFrameStartTime:[I

    iget-object v1, p1, Lcom/dchoc/spriteobject/Animation;->mFrameReference:[I

    iput-object v1, p0, Lcom/dchoc/spriteobject/Animation;->mFrameReference:[I

    iget-boolean v1, p1, Lcom/dchoc/spriteobject/Animation;->mLoopPreference:Z

    iput-boolean v1, p0, Lcom/dchoc/spriteobject/Animation;->mLoopPreference:Z

    iget v1, p1, Lcom/dchoc/spriteobject/Animation;->mAnimationDuration:I

    iput v1, p0, Lcom/dchoc/spriteobject/Animation;->mAnimationDuration:I

    iget-boolean v1, p1, Lcom/dchoc/spriteobject/Animation;->mContinuousNestedAnimations:Z

    iput-boolean v1, p0, Lcom/dchoc/spriteobject/Animation;->mContinuousNestedAnimations:Z

    iget v1, p1, Lcom/dchoc/spriteobject/Animation;->mX:I

    iput v1, p0, Lcom/dchoc/spriteobject/Animation;->mX:I

    iget v1, p1, Lcom/dchoc/spriteobject/Animation;->mY:I

    iput v1, p0, Lcom/dchoc/spriteobject/Animation;->mY:I

    iget v1, p1, Lcom/dchoc/spriteobject/Animation;->mWidth:I

    iput v1, p0, Lcom/dchoc/spriteobject/Animation;->mWidth:I

    iget v1, p1, Lcom/dchoc/spriteobject/Animation;->mHeight:I

    iput v1, p0, Lcom/dchoc/spriteobject/Animation;->mHeight:I

    iget v1, p1, Lcom/dchoc/spriteobject/Animation;->mAlignment:I

    iput v1, p0, Lcom/dchoc/spriteobject/Animation;->mAlignment:I

    iget-boolean v1, p1, Lcom/dchoc/spriteobject/Animation;->mCustomScale:Z

    iput-boolean v1, p0, Lcom/dchoc/spriteobject/Animation;->mCustomScale:Z

    iget v1, p1, Lcom/dchoc/spriteobject/Animation;->mCustomScaleValue:F

    iput v1, p0, Lcom/dchoc/spriteobject/Animation;->mCustomScaleValue:F

    iget v1, p1, Lcom/dchoc/spriteobject/Animation;->mTimelineX:I

    iput v1, p0, Lcom/dchoc/spriteobject/Animation;->mTimelineX:I

    iget v1, p1, Lcom/dchoc/spriteobject/Animation;->mTimelineY:I

    iput v1, p0, Lcom/dchoc/spriteobject/Animation;->mTimelineY:I

    iget v1, p1, Lcom/dchoc/spriteobject/Animation;->mTimelineWidth:I

    iput v1, p0, Lcom/dchoc/spriteobject/Animation;->mTimelineWidth:I

    iget v1, p1, Lcom/dchoc/spriteobject/Animation;->mTimelineHeight:I

    iput v1, p0, Lcom/dchoc/spriteobject/Animation;->mTimelineHeight:I

    iget-object v1, p1, Lcom/dchoc/spriteobject/Animation;->mTimeline:[Lcom/dchoc/spriteobject/TimelineChannel;

    iput-object v1, p0, Lcom/dchoc/spriteobject/Animation;->mTimeline:[Lcom/dchoc/spriteobject/TimelineChannel;

    iget-boolean v1, p1, Lcom/dchoc/spriteobject/Animation;->mFrameBufferCaching:Z

    iput-boolean v1, p0, Lcom/dchoc/spriteobject/Animation;->mFrameBufferCaching:Z

    iget-object v1, p1, Lcom/dchoc/spriteobject/Animation;->mFrame:[Lcom/dchoc/spriteobject/AnimationFrame;

    array-length v2, v1

    new-array v1, v2, [Lcom/dchoc/spriteobject/AnimationFrame;

    iput-object v1, p0, Lcom/dchoc/spriteobject/Animation;->mFrame:[Lcom/dchoc/spriteobject/AnimationFrame;

    move v1, v0

    :goto_0
    if-ge v1, v2, :cond_1

    invoke-virtual {p0, v1}, Lcom/dchoc/spriteobject/Animation;->isFrameReference(I)Z

    move-result v3

    if-nez v3, :cond_0

    iget-object v3, p0, Lcom/dchoc/spriteobject/Animation;->mFrame:[Lcom/dchoc/spriteobject/AnimationFrame;

    iget-object v4, p1, Lcom/dchoc/spriteobject/Animation;->mFrame:[Lcom/dchoc/spriteobject/AnimationFrame;

    aget-object v4, v4, v1

    invoke-virtual {v4, p0}, Lcom/dchoc/spriteobject/AnimationFrame;->clone(Lcom/dchoc/spriteobject/Animation;)Lcom/dchoc/spriteobject/AnimationFrame;

    move-result-object v4

    aput-object v4, v3, v1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    const/4 v1, 0x1

    if-le v2, v1, :cond_3

    :goto_1
    if-ge v0, v2, :cond_3

    iget-object v1, p0, Lcom/dchoc/spriteobject/Animation;->mFrameReference:[I

    aget v1, v1, v0

    invoke-virtual {p0, v0}, Lcom/dchoc/spriteobject/Animation;->isFrameReference(I)Z

    move-result v3

    if-eqz v3, :cond_2

    iget-object v3, p0, Lcom/dchoc/spriteobject/Animation;->mFrame:[Lcom/dchoc/spriteobject/AnimationFrame;

    iget-object v4, p0, Lcom/dchoc/spriteobject/Animation;->mFrame:[Lcom/dchoc/spriteobject/AnimationFrame;

    aget-object v1, v4, v1

    aput-object v1, v3, v0

    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_3
    const/4 v0, -0x1

    iput v0, p0, Lcom/dchoc/spriteobject/Animation;->mHDRid:I

    return-void
.end method


# virtual methods
.method public addAsBundleListener(I)V
    .locals 4

    const/4 v3, -0x1

    const/4 v1, 0x0

    move v0, v1

    :goto_0
    iget-object v2, p0, Lcom/dchoc/spriteobject/Animation;->mBundleDependencies:[I

    array-length v2, v2

    if-ge v0, v2, :cond_3

    iget-object v2, p0, Lcom/dchoc/spriteobject/Animation;->mBundleDependencies:[I

    aget v2, v2, v0

    if-ne v2, v3, :cond_0

    iget-object v2, p0, Lcom/dchoc/spriteobject/Animation;->mBundleDependencies:[I

    aput p1, v2, v0

    const/4 v0, 0x1

    :goto_1
    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/dchoc/spriteobject/Animation;->mBundleDependencies:[I

    array-length v0, v0

    mul-int/lit8 v0, v0, 0x2

    new-array v2, v0, [I

    :goto_2
    iget-object v0, p0, Lcom/dchoc/spriteobject/Animation;->mBundleDependencies:[I

    array-length v0, v0

    if-ge v1, v0, :cond_1

    iget-object v0, p0, Lcom/dchoc/spriteobject/Animation;->mBundleDependencies:[I

    aget v0, v0, v1

    aput v0, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/dchoc/spriteobject/Animation;->mBundleDependencies:[I

    array-length v0, v0

    aput p1, v2, v0

    iget-object v0, p0, Lcom/dchoc/spriteobject/Animation;->mBundleDependencies:[I

    array-length v0, v0

    add-int/lit8 v0, v0, 0x1

    :goto_3
    array-length v1, v2

    if-ge v0, v1, :cond_2

    aput v3, v2, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_3

    :cond_2
    invoke-static {p1, p0}, Lcom/dchoc/spriteobject/ServerAssetLoader;->requestBundle(ILcom/dchoc/spriteobject/ServerAssetListener;)Z

    return-void

    :cond_3
    move v0, v1

    goto :goto_1
.end method

.method public addAsBundleListener([I)V
    .locals 3

    if-nez p1, :cond_1

    :cond_0
    return-void

    :cond_1
    const/4 v0, 0x0

    :goto_0
    array-length v1, p1

    if-ge v0, v1, :cond_0

    aget v1, p1, v0

    const/4 v2, -0x1

    if-eq v1, v2, :cond_2

    aget v1, p1, v0

    invoke-virtual {p0, v1}, Lcom/dchoc/spriteobject/Animation;->addAsBundleListener(I)V

    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method public assetBundleLoaded(IZ)V
    .locals 6

    const/4 v3, 0x1

    const/4 v1, 0x0

    const/4 v5, -0x1

    if-eqz p2, :cond_3

    move v0, v1

    move v2, v3

    :goto_0
    iget-object v4, p0, Lcom/dchoc/spriteobject/Animation;->mBundleDependencies:[I

    array-length v4, v4

    if-ge v0, v4, :cond_2

    iget-object v4, p0, Lcom/dchoc/spriteobject/Animation;->mBundleDependencies:[I

    aget v4, v4, v0

    if-ne v4, p1, :cond_1

    iget-object v4, p0, Lcom/dchoc/spriteobject/Animation;->mBundleDependencies:[I

    aput v5, v4, v0

    :cond_0
    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    iget-object v4, p0, Lcom/dchoc/spriteobject/Animation;->mBundleDependencies:[I

    aget v4, v4, v0

    if-eq v4, v5, :cond_0

    move v2, v1

    goto :goto_1

    :cond_2
    if-eqz v2, :cond_3

    iput-boolean v3, p0, Lcom/dchoc/spriteobject/Animation;->mSwapAnimation:Z

    :cond_3
    return-void
.end method

.method public checkHD()I
    .locals 1

    iget-boolean v0, p0, Lcom/dchoc/spriteobject/Animation;->mSwapAnimation:Z

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/dchoc/spriteobject/Animation;->mHDRid:I

    :goto_0
    return v0

    :cond_0
    const/4 v0, -0x1

    goto :goto_0
.end method

.method public clone()Lcom/dchoc/spriteobject/Animation;
    .locals 7

    const/4 v0, 0x0

    new-instance v2, Lcom/dchoc/spriteobject/Animation;

    invoke-direct {v2}, Lcom/dchoc/spriteobject/Animation;-><init>()V

    iget-object v1, p0, Lcom/dchoc/spriteobject/Animation;->mFrameDuration:[I

    iput-object v1, v2, Lcom/dchoc/spriteobject/Animation;->mFrameDuration:[I

    iget-object v1, p0, Lcom/dchoc/spriteobject/Animation;->mFrameStartTime:[I

    iput-object v1, v2, Lcom/dchoc/spriteobject/Animation;->mFrameStartTime:[I

    iget-object v1, p0, Lcom/dchoc/spriteobject/Animation;->mFrameReference:[I

    iput-object v1, v2, Lcom/dchoc/spriteobject/Animation;->mFrameReference:[I

    iget-boolean v1, p0, Lcom/dchoc/spriteobject/Animation;->mLoopPreference:Z

    iput-boolean v1, v2, Lcom/dchoc/spriteobject/Animation;->mLoopPreference:Z

    iget v1, p0, Lcom/dchoc/spriteobject/Animation;->mAnimationDuration:I

    iput v1, v2, Lcom/dchoc/spriteobject/Animation;->mAnimationDuration:I

    iget-boolean v1, p0, Lcom/dchoc/spriteobject/Animation;->mContinuousNestedAnimations:Z

    iput-boolean v1, v2, Lcom/dchoc/spriteobject/Animation;->mContinuousNestedAnimations:Z

    iget v1, p0, Lcom/dchoc/spriteobject/Animation;->mX:I

    iput v1, v2, Lcom/dchoc/spriteobject/Animation;->mX:I

    iget v1, p0, Lcom/dchoc/spriteobject/Animation;->mY:I

    iput v1, v2, Lcom/dchoc/spriteobject/Animation;->mY:I

    iget v1, p0, Lcom/dchoc/spriteobject/Animation;->mWidth:I

    iput v1, v2, Lcom/dchoc/spriteobject/Animation;->mWidth:I

    iget v1, p0, Lcom/dchoc/spriteobject/Animation;->mHeight:I

    iput v1, v2, Lcom/dchoc/spriteobject/Animation;->mHeight:I

    iget v1, p0, Lcom/dchoc/spriteobject/Animation;->mAlignment:I

    iput v1, v2, Lcom/dchoc/spriteobject/Animation;->mAlignment:I

    iget-boolean v1, p0, Lcom/dchoc/spriteobject/Animation;->mCustomScale:Z

    iput-boolean v1, v2, Lcom/dchoc/spriteobject/Animation;->mCustomScale:Z

    iget v1, p0, Lcom/dchoc/spriteobject/Animation;->mCustomScaleValue:F

    iput v1, v2, Lcom/dchoc/spriteobject/Animation;->mCustomScaleValue:F

    iget v1, p0, Lcom/dchoc/spriteobject/Animation;->mHDRid:I

    iput v1, v2, Lcom/dchoc/spriteobject/Animation;->mHDRid:I

    iget-boolean v1, p0, Lcom/dchoc/spriteobject/Animation;->mSwapAnimation:Z

    iput-boolean v1, v2, Lcom/dchoc/spriteobject/Animation;->mSwapAnimation:Z

    iget v1, p0, Lcom/dchoc/spriteobject/Animation;->mResourceID:I

    iput v1, v2, Lcom/dchoc/spriteobject/Animation;->mResourceID:I

    iget v1, p0, Lcom/dchoc/spriteobject/Animation;->mTimelineX:I

    iput v1, v2, Lcom/dchoc/spriteobject/Animation;->mTimelineX:I

    iget v1, p0, Lcom/dchoc/spriteobject/Animation;->mTimelineY:I

    iput v1, v2, Lcom/dchoc/spriteobject/Animation;->mTimelineY:I

    iget v1, p0, Lcom/dchoc/spriteobject/Animation;->mTimelineWidth:I

    iput v1, v2, Lcom/dchoc/spriteobject/Animation;->mTimelineWidth:I

    iget v1, p0, Lcom/dchoc/spriteobject/Animation;->mTimelineHeight:I

    iput v1, v2, Lcom/dchoc/spriteobject/Animation;->mTimelineHeight:I

    iget-object v1, p0, Lcom/dchoc/spriteobject/Animation;->mTimeline:[Lcom/dchoc/spriteobject/TimelineChannel;

    iput-object v1, v2, Lcom/dchoc/spriteobject/Animation;->mTimeline:[Lcom/dchoc/spriteobject/TimelineChannel;

    iget-boolean v1, p0, Lcom/dchoc/spriteobject/Animation;->mFrameBufferCaching:Z

    iput-boolean v1, v2, Lcom/dchoc/spriteobject/Animation;->mFrameBufferCaching:Z

    iget-object v1, p0, Lcom/dchoc/spriteobject/Animation;->mFrame:[Lcom/dchoc/spriteobject/AnimationFrame;

    array-length v3, v1

    new-array v1, v3, [Lcom/dchoc/spriteobject/AnimationFrame;

    iput-object v1, v2, Lcom/dchoc/spriteobject/Animation;->mFrame:[Lcom/dchoc/spriteobject/AnimationFrame;

    move v1, v0

    :goto_0
    if-ge v1, v3, :cond_1

    invoke-virtual {p0, v1}, Lcom/dchoc/spriteobject/Animation;->isFrameReference(I)Z

    move-result v4

    if-nez v4, :cond_0

    iget-object v4, v2, Lcom/dchoc/spriteobject/Animation;->mFrame:[Lcom/dchoc/spriteobject/AnimationFrame;

    iget-object v5, p0, Lcom/dchoc/spriteobject/Animation;->mFrame:[Lcom/dchoc/spriteobject/AnimationFrame;

    aget-object v5, v5, v1

    invoke-virtual {v5, v2}, Lcom/dchoc/spriteobject/AnimationFrame;->clone(Lcom/dchoc/spriteobject/Animation;)Lcom/dchoc/spriteobject/AnimationFrame;

    move-result-object v5

    aput-object v5, v4, v1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    const/4 v1, 0x1

    if-le v3, v1, :cond_3

    move v1, v0

    :goto_1
    if-ge v1, v3, :cond_3

    iget-object v4, p0, Lcom/dchoc/spriteobject/Animation;->mFrameReference:[I

    aget v4, v4, v1

    invoke-virtual {p0, v1}, Lcom/dchoc/spriteobject/Animation;->isFrameReference(I)Z

    move-result v5

    if-eqz v5, :cond_2

    iget-object v5, v2, Lcom/dchoc/spriteobject/Animation;->mFrame:[Lcom/dchoc/spriteobject/AnimationFrame;

    iget-object v6, v2, Lcom/dchoc/spriteobject/Animation;->mFrame:[Lcom/dchoc/spriteobject/AnimationFrame;

    aget-object v4, v6, v4

    aput-object v4, v5, v1

    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_3
    iget-object v1, p0, Lcom/dchoc/spriteobject/Animation;->mBundleDependencies:[I

    array-length v1, v1

    new-array v1, v1, [I

    iput-object v1, v2, Lcom/dchoc/spriteobject/Animation;->mBundleDependencies:[I

    :goto_2
    iget-object v1, p0, Lcom/dchoc/spriteobject/Animation;->mBundleDependencies:[I

    array-length v1, v1

    if-ge v0, v1, :cond_4

    iget-object v1, v2, Lcom/dchoc/spriteobject/Animation;->mBundleDependencies:[I

    iget-object v3, p0, Lcom/dchoc/spriteobject/Animation;->mBundleDependencies:[I

    aget v3, v3, v0

    aput v3, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    :cond_4
    return-object v2
.end method

.method public bridge synthetic clone()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/dchoc/spriteobject/Animation;->clone()Lcom/dchoc/spriteobject/Animation;

    move-result-object v0

    return-object v0
.end method

.method public continuousNestedAnimations()Z
    .locals 1

    iget-boolean v0, p0, Lcom/dchoc/spriteobject/Animation;->mContinuousNestedAnimations:Z

    return v0
.end method

.method public doDraw(FFII)V
    .locals 4

    invoke-virtual {p0}, Lcom/dchoc/spriteobject/Animation;->getDuration()I

    move-result v0

    if-lt p4, v0, :cond_2

    rem-int v0, p4, v0

    :goto_0
    invoke-virtual {p0, v0}, Lcom/dchoc/spriteobject/Animation;->getFrameInTime(I)I

    move-result v1

    invoke-virtual {p0}, Lcom/dchoc/spriteobject/Animation;->continuousNestedAnimations()Z

    move-result v2

    if-nez v2, :cond_0

    invoke-virtual {p0, v1}, Lcom/dchoc/spriteobject/Animation;->getFrameStartTime(I)I

    move-result v2

    sub-int p4, v0, v2

    :cond_0
    invoke-virtual {p0, v1}, Lcom/dchoc/spriteobject/Animation;->getFrame(I)Lcom/dchoc/spriteobject/AnimationFrame;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/AnimationFrame;->resetNestingsIndex()V

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/dchoc/spriteobject/AnimationFrame;->doDraw(FFII)V

    :goto_1
    return-void

    :cond_1
    const-string v0, "Animation"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Invalid frame index "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " for "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/dchoc/spriteobject/Animation;->mResourceID:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    :cond_2
    move v0, p4

    goto :goto_0
.end method

.method public freeResources()V
    .locals 1

    const/4 v0, -0x1

    invoke-static {p0, v0}, Lcom/dchoc/spriteobject/DavinciUtilities;->modRefCounters(Lcom/dchoc/spriteobject/Animation;I)V

    return-void
.end method

.method public getAlignment()I
    .locals 1

    iget v0, p0, Lcom/dchoc/spriteobject/Animation;->mAlignment:I

    return v0
.end method

.method public getBundleDependencies()[I
    .locals 1

    iget-object v0, p0, Lcom/dchoc/spriteobject/Animation;->mBundleDependencies:[I

    return-object v0
.end method

.method public getCustomScaleValue()F
    .locals 1

    iget v0, p0, Lcom/dchoc/spriteobject/Animation;->mCustomScaleValue:F

    return v0
.end method

.method public getDuration()I
    .locals 1

    iget v0, p0, Lcom/dchoc/spriteobject/Animation;->mAnimationDuration:I

    return v0
.end method

.method public getFrame(I)Lcom/dchoc/spriteobject/AnimationFrame;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/spriteobject/Animation;->mFrame:[Lcom/dchoc/spriteobject/AnimationFrame;

    if-eqz v0, :cond_0

    if-ltz p1, :cond_0

    iget-object v0, p0, Lcom/dchoc/spriteobject/Animation;->mFrame:[Lcom/dchoc/spriteobject/AnimationFrame;

    array-length v0, v0

    if-ge p1, v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/spriteobject/Animation;->mFrame:[Lcom/dchoc/spriteobject/AnimationFrame;

    aget-object v0, v0, p1

    :goto_0
    return-object v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public getFrameColorModification(I)I
    .locals 3

    invoke-virtual {p0}, Lcom/dchoc/spriteobject/Animation;->hasTimeline()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    invoke-virtual {p0, p1}, Lcom/dchoc/spriteobject/Animation;->getFrameStartTime(I)I

    move-result v1

    invoke-virtual {p0}, Lcom/dchoc/spriteobject/Animation;->isLoopingPreferenced()Z

    move-result v2

    invoke-virtual {p0, v0, v1, v2}, Lcom/dchoc/spriteobject/Animation;->getTimelineValue(IIZ)I

    move-result v0

    :goto_0
    return v0

    :cond_0
    const v0, -0x7f7f80

    goto :goto_0
.end method

.method public getFrameCount()I
    .locals 1

    iget-object v0, p0, Lcom/dchoc/spriteobject/Animation;->mFrame:[Lcom/dchoc/spriteobject/AnimationFrame;

    array-length v0, v0

    return v0
.end method

.method public getFrameDuration(I)I
    .locals 1

    if-ltz p1, :cond_0

    iget-object v0, p0, Lcom/dchoc/spriteobject/Animation;->mFrameDuration:[I

    array-length v0, v0

    if-lt p1, v0, :cond_1

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_1
    iget-object v0, p0, Lcom/dchoc/spriteobject/Animation;->mFrameDuration:[I

    aget v0, v0, p1

    goto :goto_0
.end method

.method public getFrameInTime(I)I
    .locals 2

    iget-object v0, p0, Lcom/dchoc/spriteobject/Animation;->mFrameDuration:[I

    array-length v0, v0

    :cond_0
    add-int/lit8 v0, v0, -0x1

    if-ltz v0, :cond_1

    iget-object v1, p0, Lcom/dchoc/spriteobject/Animation;->mFrameStartTime:[I

    aget v1, v1, v0

    if-lt p1, v1, :cond_0

    :goto_0
    return v0

    :cond_1
    const/4 v0, -0x1

    goto :goto_0
.end method

.method public getFrameStartTime(I)I
    .locals 1

    if-ltz p1, :cond_0

    iget-object v0, p0, Lcom/dchoc/spriteobject/Animation;->mFrameStartTime:[I

    array-length v0, v0

    if-lt p1, v0, :cond_1

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_1
    iget-object v0, p0, Lcom/dchoc/spriteobject/Animation;->mFrameStartTime:[I

    aget v0, v0, p1

    goto :goto_0
.end method

.method public getGfxProfile()I
    .locals 1

    iget v0, p0, Lcom/dchoc/spriteobject/Animation;->mGfxProfile:I

    return v0
.end method

.method public getHeight()I
    .locals 2

    iget v0, p0, Lcom/dchoc/spriteobject/Animation;->mTimelineHeight:I

    int-to-float v0, v0

    iget v1, p0, Lcom/dchoc/spriteobject/Animation;->mCustomScaleValue:F

    mul-float/2addr v0, v1

    float-to-int v0, v0

    return v0
.end method

.method public getResourceID()I
    .locals 1

    iget v0, p0, Lcom/dchoc/spriteobject/Animation;->mResourceID:I

    return v0
.end method

.method public getTimelineValue(IIZ)I
    .locals 2

    invoke-virtual {p0}, Lcom/dchoc/spriteobject/Animation;->getDuration()I

    move-result v0

    if-lt p2, v0, :cond_3

    if-eqz p3, :cond_2

    rem-int v0, p2, v0

    :goto_0
    iget-object v1, p0, Lcom/dchoc/spriteobject/Animation;->mTimeline:[Lcom/dchoc/spriteobject/TimelineChannel;

    aget-object v1, v1, p1

    invoke-virtual {v1, v0, p3}, Lcom/dchoc/spriteobject/TimelineChannel;->getValue(IZ)I

    move-result v0

    iget-boolean v1, p0, Lcom/dchoc/spriteobject/Animation;->mCustomScale:Z

    if-eqz v1, :cond_1

    const/4 v1, 0x4

    if-eq p1, v1, :cond_0

    const/4 v1, 0x3

    if-eq p1, v1, :cond_0

    const/4 v1, 0x1

    if-eq p1, v1, :cond_0

    const/4 v1, 0x2

    if-ne p1, v1, :cond_1

    :cond_0
    int-to-float v0, v0

    iget v1, p0, Lcom/dchoc/spriteobject/Animation;->mCustomScaleValue:F

    mul-float/2addr v0, v1

    float-to-int v0, v0

    :cond_1
    return v0

    :cond_2
    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    :cond_3
    move v0, p2

    goto :goto_0
.end method

.method public getWidth()I
    .locals 2

    iget v0, p0, Lcom/dchoc/spriteobject/Animation;->mTimelineWidth:I

    int-to-float v0, v0

    iget v1, p0, Lcom/dchoc/spriteobject/Animation;->mCustomScaleValue:F

    mul-float/2addr v0, v1

    float-to-int v0, v0

    return v0
.end method

.method public getWithoutTimelineHeight()I
    .locals 1

    iget v0, p0, Lcom/dchoc/spriteobject/Animation;->mHeight:I

    return v0
.end method

.method public getWithoutTimelineWidth()I
    .locals 1

    iget v0, p0, Lcom/dchoc/spriteobject/Animation;->mWidth:I

    return v0
.end method

.method public getWithoutTimelineX()I
    .locals 1

    iget v0, p0, Lcom/dchoc/spriteobject/Animation;->mX:I

    return v0
.end method

.method public getWithoutTimelineY()I
    .locals 1

    iget v0, p0, Lcom/dchoc/spriteobject/Animation;->mY:I

    return v0
.end method

.method public getX()I
    .locals 2

    iget v0, p0, Lcom/dchoc/spriteobject/Animation;->mTimelineX:I

    int-to-float v0, v0

    iget v1, p0, Lcom/dchoc/spriteobject/Animation;->mCustomScaleValue:F

    mul-float/2addr v0, v1

    float-to-int v0, v0

    return v0
.end method

.method public getY()I
    .locals 2

    iget v0, p0, Lcom/dchoc/spriteobject/Animation;->mTimelineY:I

    int-to-float v0, v0

    iget v1, p0, Lcom/dchoc/spriteobject/Animation;->mCustomScaleValue:F

    mul-float/2addr v0, v1

    float-to-int v0, v0

    return v0
.end method

.method public hasNestedAnimations(I)Z
    .locals 1

    invoke-virtual {p0, p1}, Lcom/dchoc/spriteobject/Animation;->getFrame(I)Lcom/dchoc/spriteobject/AnimationFrame;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/AnimationFrame;->hasNestedAnimations()Z

    move-result v0

    return v0
.end method

.method public hasTimeline()Z
    .locals 2

    iget-object v0, p0, Lcom/dchoc/spriteobject/Animation;->mTimeline:[Lcom/dchoc/spriteobject/TimelineChannel;

    if-eqz v0, :cond_1

    const/4 v0, 0x6

    :cond_0
    add-int/lit8 v0, v0, -0x1

    if-ltz v0, :cond_1

    iget-object v1, p0, Lcom/dchoc/spriteobject/Animation;->mTimeline:[Lcom/dchoc/spriteobject/TimelineChannel;

    aget-object v1, v1, v0

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/TimelineChannel;->getEventCount()I

    move-result v1

    if-lez v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isCustomScale()Z
    .locals 1

    iget-boolean v0, p0, Lcom/dchoc/spriteobject/Animation;->mCustomScale:Z

    return v0
.end method

.method public isFrameBufferCachingEnabled()Z
    .locals 1

    iget-boolean v0, p0, Lcom/dchoc/spriteobject/Animation;->mFrameBufferCaching:Z

    return v0
.end method

.method public isFrameReference(I)Z
    .locals 3

    const/4 v0, 0x1

    invoke-virtual {p0}, Lcom/dchoc/spriteobject/Animation;->getFrameCount()I

    move-result v1

    if-le v1, v0, :cond_0

    iget-object v1, p0, Lcom/dchoc/spriteobject/Animation;->mFrameReference:[I

    aget v1, v1, p1

    const/16 v2, 0xff

    if-eq v1, v2, :cond_0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isLoopingPreferenced()Z
    .locals 1

    iget-boolean v0, p0, Lcom/dchoc/spriteobject/Animation;->mLoopPreference:Z

    return v0
.end method

.method public setCustomScaleValue(F)V
    .locals 1

    const/high16 v0, 0x3f800000    # 1.0f

    cmpl-float v0, p1, v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    iput-boolean v0, p0, Lcom/dchoc/spriteobject/Animation;->mCustomScale:Z

    iput p1, p0, Lcom/dchoc/spriteobject/Animation;->mCustomScaleValue:F

    return-void

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public setFrameBufferCaching(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/dchoc/spriteobject/Animation;->mFrameBufferCaching:Z

    return-void
.end method
