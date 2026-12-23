.class public Lcom/dchoc/spriteobject/AnimationFrame;
.super Ljava/lang/Object;


# static fields
.field private static final COLLISION_BOX_COUNT_0:[Lcom/dchoc/spriteobject/CollisionBox;

.field private static final COLLISION_POLYGON_COUNT_0:I = -0x1

.field public static final MAX_DURATION:I = 0x7fffffff

.field private static final PARTICLE_EMITTER_COUNT_0:[Lcom/dchoc/spriteobject/ParticleEmitter;

.field private static final POLYGON_COUNT_0:[[F

.field private static final RENDERABLE_COUNT_0:[[I

.field private static final SCALED_NESTINGS:[I

.field private static smFrameBufferCacheFree:Ljava/util/Vector;

.field private static smImageCacheReturnValue:[I


# instance fields
.field private mCollisionBox:[Lcom/dchoc/spriteobject/CollisionBox;

.field private mCollisionPolygon:I

.field private mFrameBuffer:Lcom/dchoc/toolkit/DChocImage;

.field private mHeight:I

.field private mNestingsIndex:S

.field private mParentAnimRid:I

.field private mParentAnimation:Lcom/dchoc/spriteobject/Animation;

.field private mParticleEmitter:[Lcom/dchoc/spriteobject/ParticleEmitter;

.field private mPolygon:[[F

.field private mRenderable:[[I

.field private mWidth:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const/4 v1, 0x0

    const/16 v0, 0x1b

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Lcom/dchoc/spriteobject/AnimationFrame;->SCALED_NESTINGS:[I

    new-array v0, v1, [Lcom/dchoc/spriteobject/CollisionBox;

    sput-object v0, Lcom/dchoc/spriteobject/AnimationFrame;->COLLISION_BOX_COUNT_0:[Lcom/dchoc/spriteobject/CollisionBox;

    new-array v0, v1, [Lcom/dchoc/spriteobject/ParticleEmitter;

    sput-object v0, Lcom/dchoc/spriteobject/AnimationFrame;->PARTICLE_EMITTER_COUNT_0:[Lcom/dchoc/spriteobject/ParticleEmitter;

    new-array v0, v1, [[I

    sput-object v0, Lcom/dchoc/spriteobject/AnimationFrame;->RENDERABLE_COUNT_0:[[I

    new-array v0, v1, [[F

    sput-object v0, Lcom/dchoc/spriteobject/AnimationFrame;->POLYGON_COUNT_0:[[F

    const/4 v0, 0x2

    new-array v0, v0, [I

    sput-object v0, Lcom/dchoc/spriteobject/AnimationFrame;->smImageCacheReturnValue:[I

    return-void

    :array_0
    .array-data 4
        0x10c67
        0x10c59
        0x10c6b
        0x10c63
        0x10c4f
        0x11ec7
        0x11e23
        0x11ec3
        0x11f56
        0x11dad
        0x11f31
        0x11da9
        0x11dbd
        0x11ded
        0x11e91
        0x11ed1
        0x11efa
        0x11eb9
        0x11da5
        0x11ee1
        0x11d71
        0x11de9
        0x11dca
        0x11e19
        0x11e2a
        0x11fbd
        0x11fab
    .end array-data
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(ZLcom/dchoc/spriteobject/Animation;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-eqz p1, :cond_0

    sget-object v0, Lcom/dchoc/spriteobject/AnimationFrame;->COLLISION_BOX_COUNT_0:[Lcom/dchoc/spriteobject/CollisionBox;

    iput-object v0, p0, Lcom/dchoc/spriteobject/AnimationFrame;->mCollisionBox:[Lcom/dchoc/spriteobject/CollisionBox;

    sget-object v0, Lcom/dchoc/spriteobject/AnimationFrame;->PARTICLE_EMITTER_COUNT_0:[Lcom/dchoc/spriteobject/ParticleEmitter;

    iput-object v0, p0, Lcom/dchoc/spriteobject/AnimationFrame;->mParticleEmitter:[Lcom/dchoc/spriteobject/ParticleEmitter;

    sget-object v0, Lcom/dchoc/spriteobject/AnimationFrame;->RENDERABLE_COUNT_0:[[I

    iput-object v0, p0, Lcom/dchoc/spriteobject/AnimationFrame;->mRenderable:[[I

    sget-object v0, Lcom/dchoc/spriteobject/AnimationFrame;->POLYGON_COUNT_0:[[F

    iput-object v0, p0, Lcom/dchoc/spriteobject/AnimationFrame;->mPolygon:[[F

    :cond_0
    const/4 v0, -0x1

    iput v0, p0, Lcom/dchoc/spriteobject/AnimationFrame;->mCollisionPolygon:I

    iput-object p2, p0, Lcom/dchoc/spriteobject/AnimationFrame;->mParentAnimation:Lcom/dchoc/spriteobject/Animation;

    return-void
.end method

.method private getParticleEmitterCount()I
    .locals 3

    const/4 v0, 0x0

    iget-object v1, p0, Lcom/dchoc/spriteobject/AnimationFrame;->mParticleEmitter:[Lcom/dchoc/spriteobject/ParticleEmitter;

    if-nez v1, :cond_0

    :goto_0
    return v0

    :cond_0
    move v1, v0

    :goto_1
    iget-object v2, p0, Lcom/dchoc/spriteobject/AnimationFrame;->mParticleEmitter:[Lcom/dchoc/spriteobject/ParticleEmitter;

    array-length v2, v2

    if-ge v0, v2, :cond_2

    iget-object v2, p0, Lcom/dchoc/spriteobject/AnimationFrame;->mParticleEmitter:[Lcom/dchoc/spriteobject/ParticleEmitter;

    aget-object v2, v2, v0

    if-eqz v2, :cond_1

    add-int/lit8 v1, v1, 0x1

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_2
    move v0, v1

    goto :goto_0
.end method


# virtual methods
.method public clone(Lcom/dchoc/spriteobject/Animation;)Lcom/dchoc/spriteobject/AnimationFrame;
    .locals 5

    new-instance v1, Lcom/dchoc/spriteobject/AnimationFrame;

    invoke-direct {v1}, Lcom/dchoc/spriteobject/AnimationFrame;-><init>()V

    iput-object p1, v1, Lcom/dchoc/spriteobject/AnimationFrame;->mParentAnimation:Lcom/dchoc/spriteobject/Animation;

    iget-object v0, p0, Lcom/dchoc/spriteobject/AnimationFrame;->mFrameBuffer:Lcom/dchoc/toolkit/DChocImage;

    iput-object v0, v1, Lcom/dchoc/spriteobject/AnimationFrame;->mFrameBuffer:Lcom/dchoc/toolkit/DChocImage;

    iget-object v0, p0, Lcom/dchoc/spriteobject/AnimationFrame;->mRenderable:[[I

    iput-object v0, v1, Lcom/dchoc/spriteobject/AnimationFrame;->mRenderable:[[I

    iget-object v0, p0, Lcom/dchoc/spriteobject/AnimationFrame;->mPolygon:[[F

    iput-object v0, v1, Lcom/dchoc/spriteobject/AnimationFrame;->mPolygon:[[F

    iget v0, p0, Lcom/dchoc/spriteobject/AnimationFrame;->mCollisionPolygon:I

    iput v0, v1, Lcom/dchoc/spriteobject/AnimationFrame;->mCollisionPolygon:I

    iget-object v0, p0, Lcom/dchoc/spriteobject/AnimationFrame;->mCollisionBox:[Lcom/dchoc/spriteobject/CollisionBox;

    iput-object v0, v1, Lcom/dchoc/spriteobject/AnimationFrame;->mCollisionBox:[Lcom/dchoc/spriteobject/CollisionBox;

    iget v0, p0, Lcom/dchoc/spriteobject/AnimationFrame;->mWidth:I

    iput v0, v1, Lcom/dchoc/spriteobject/AnimationFrame;->mWidth:I

    iget v0, p0, Lcom/dchoc/spriteobject/AnimationFrame;->mHeight:I

    iput v0, v1, Lcom/dchoc/spriteobject/AnimationFrame;->mHeight:I

    iget-object v0, p0, Lcom/dchoc/spriteobject/AnimationFrame;->mParticleEmitter:[Lcom/dchoc/spriteobject/ParticleEmitter;

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/dchoc/spriteobject/AnimationFrame;->getParticleEmitterCount()I

    move-result v2

    new-array v0, v2, [Lcom/dchoc/spriteobject/ParticleEmitter;

    iput-object v0, v1, Lcom/dchoc/spriteobject/AnimationFrame;->mParticleEmitter:[Lcom/dchoc/spriteobject/ParticleEmitter;

    const/4 v0, 0x0

    :goto_0
    if-ge v0, v2, :cond_0

    iget-object v3, v1, Lcom/dchoc/spriteobject/AnimationFrame;->mParticleEmitter:[Lcom/dchoc/spriteobject/ParticleEmitter;

    iget-object v4, p0, Lcom/dchoc/spriteobject/AnimationFrame;->mParticleEmitter:[Lcom/dchoc/spriteobject/ParticleEmitter;

    aget-object v4, v4, v0

    invoke-virtual {v4}, Lcom/dchoc/spriteobject/ParticleEmitter;->clone()Lcom/dchoc/spriteobject/ParticleEmitter;

    move-result-object v4

    aput-object v4, v3, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-object v1
.end method

.method public doDraw(FFII)V
    .locals 20

    const/4 v12, 0x0

    const/4 v11, 0x0

    const/4 v10, 0x0

    const/4 v9, 0x0

    const/4 v8, 0x0

    invoke-static {}, Lcom/dchoc/opengl/OGL;->getPivotX()F

    move-result v14

    invoke-static {}, Lcom/dchoc/opengl/OGL;->getPivotY()F

    move-result v15

    invoke-static/range {p1 .. p2}, Lcom/dchoc/opengl/OGL;->setPivot(FF)V

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/dchoc/spriteobject/AnimationFrame;->mRenderable:[[I

    array-length v0, v2

    move/from16 v16, v0

    const/4 v2, 0x0

    move v13, v2

    :goto_0
    move/from16 v0, v16

    if-ge v13, v0, :cond_1a

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/dchoc/spriteobject/AnimationFrame;->mRenderable:[[I

    aget-object v7, v2, v13

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/dchoc/spriteobject/AnimationFrame;->mPolygon:[[F

    aget-object v2, v2, v13

    const/4 v3, 0x0

    aget v3, v7, v3

    const/4 v4, 0x1

    if-ne v3, v4, :cond_5

    const/4 v2, 0x1

    aget v3, v7, v2

    const/4 v2, 0x2

    aget v4, v7, v2

    const/4 v2, 0x3

    aget v5, v7, v2

    sget v2, Lcom/dchoc/spriteobject/DavinciUtilities;->TRACK_IMAGEINDEX:I

    if-ne v5, v2, :cond_0

    :cond_0
    invoke-static {v5}, Lcom/dchoc/spriteobject/DavinciUtilities;->getImageFromCache(I)Lcom/dchoc/opengl/OGLRegion;

    move-result-object v2

    sget v6, Lcom/dchoc/spriteobject/DavinciUtilities;->TRACK_IMAGEINDEX:I

    if-ne v5, v6, :cond_1

    :cond_1
    const/4 v5, 0x4

    aget v6, v7, v5

    const/4 v5, 0x0

    and-int/lit8 v7, v6, 0x1

    if-eqz v7, :cond_2

    const/4 v5, 0x1

    :cond_2
    and-int/lit8 v6, v6, 0x2

    if-eqz v6, :cond_3

    or-int/lit8 v5, v5, 0x2

    :cond_3
    int-to-float v3, v3

    int-to-float v4, v4

    const/16 v7, 0x14

    move/from16 v6, p3

    invoke-static/range {v2 .. v7}, Lcom/dchoc/opengl/OGL;->drawTexture(Lcom/dchoc/opengl/OGLRegion;FFIII)V

    :cond_4
    :goto_1
    add-int/lit8 v2, v13, 0x1

    move v13, v2

    goto :goto_0

    :cond_5
    const/4 v4, 0x7

    if-ne v3, v4, :cond_7

    if-nez v12, :cond_6

    const/4 v6, 0x1

    invoke-static {}, Lcom/dchoc/opengl/OGL;->getClipX()I

    move-result v5

    invoke-static {}, Lcom/dchoc/opengl/OGL;->getClipY()I

    move-result v4

    invoke-static {}, Lcom/dchoc/opengl/OGL;->getClipWidth()I

    move-result v3

    invoke-static {}, Lcom/dchoc/opengl/OGL;->getClipHeight()I

    move-result v2

    :goto_2
    const/4 v8, 0x1

    aget v8, v7, v8

    move/from16 v0, p1

    float-to-int v9, v0

    add-int/2addr v8, v9

    const/4 v9, 0x2

    aget v9, v7, v9

    move/from16 v0, p2

    float-to-int v10, v0

    add-int/2addr v9, v10

    const/4 v10, 0x3

    aget v10, v7, v10

    const/4 v11, 0x4

    aget v7, v7, v11

    invoke-static {v8, v9, v10, v7}, Lcom/dchoc/opengl/OGL;->clipRect(IIII)V

    move v8, v2

    move v9, v3

    move v10, v4

    move v11, v5

    move v12, v6

    goto :goto_1

    :cond_6
    invoke-static {v11, v10, v9, v8}, Lcom/dchoc/opengl/OGL;->setClip(IIII)V

    move v2, v8

    move v3, v9

    move v4, v10

    move v5, v11

    move v6, v12

    goto :goto_2

    :cond_7
    const/16 v4, 0x9

    if-ne v3, v4, :cond_e

    const/4 v2, 0x1

    aget v2, v7, v2

    int-to-float v2, v2

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/dchoc/spriteobject/AnimationFrame;->mParentAnimation:Lcom/dchoc/spriteobject/Animation;

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/Animation;->getCustomScaleValue()F

    move-result v3

    mul-float/2addr v3, v2

    const/4 v2, 0x2

    aget v2, v7, v2

    int-to-float v2, v2

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/dchoc/spriteobject/AnimationFrame;->mParentAnimation:Lcom/dchoc/spriteobject/Animation;

    invoke-virtual {v4}, Lcom/dchoc/spriteobject/Animation;->getCustomScaleValue()F

    move-result v4

    mul-float/2addr v2, v4

    const/4 v4, 0x4

    aget v6, v7, v4

    and-int/lit8 v4, p3, 0x1

    if-eqz v4, :cond_8

    const/high16 v4, -0x40800000    # -1.0f

    mul-float/2addr v3, v4

    :cond_8
    and-int/lit8 v4, p3, 0x2

    if-eqz v4, :cond_9

    const/high16 v4, -0x40800000    # -1.0f

    mul-float/2addr v2, v4

    :cond_9
    add-float v5, v3, p1

    add-float v4, v2, p2

    invoke-static {v6}, Lcom/dchoc/spriteobject/DavinciUtilities;->getSpriteObjectFromCache(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v6

    if-eqz v6, :cond_4

    const/high16 v2, 0x3f800000    # 1.0f

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/dchoc/spriteobject/AnimationFrame;->mParentAnimation:Lcom/dchoc/spriteobject/Animation;

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/Animation;->isCustomScale()Z

    move-result v3

    if-eqz v3, :cond_a

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/dchoc/spriteobject/AnimationFrame;->mParentAnimation:Lcom/dchoc/spriteobject/Animation;

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/Animation;->getCustomScaleValue()F

    move-result v2

    :cond_a
    invoke-static {}, Lcom/dchoc/hud/WindowManager;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_c

    const/4 v3, 0x0

    :goto_3
    sget-object v7, Lcom/dchoc/spriteobject/AnimationFrame;->SCALED_NESTINGS:[I

    array-length v7, v7

    if-ge v3, v7, :cond_c

    move-object/from16 v0, p0

    iget v7, v0, Lcom/dchoc/spriteobject/AnimationFrame;->mParentAnimRid:I

    sget-object v17, Lcom/dchoc/spriteobject/AnimationFrame;->SCALED_NESTINGS:[I

    aget v17, v17, v3

    move/from16 v0, v17

    if-ne v7, v0, :cond_b

    const/4 v7, 0x0

    invoke-virtual {v6, v7}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v7

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/dchoc/spriteobject/AnimationFrame;->mCollisionBox:[Lcom/dchoc/spriteobject/CollisionBox;

    move-object/from16 v17, v0

    move-object/from16 v0, p0

    iget-short v0, v0, Lcom/dchoc/spriteobject/AnimationFrame;->mNestingsIndex:S

    move/from16 v18, v0

    aget-object v17, v17, v18

    move-object/from16 v0, p0

    iget-short v0, v0, Lcom/dchoc/spriteobject/AnimationFrame;->mNestingsIndex:S

    move/from16 v18, v0

    add-int/lit8 v18, v18, 0x1

    move/from16 v0, v18

    int-to-short v0, v0

    move/from16 v18, v0

    move/from16 v0, v18

    move-object/from16 v1, p0

    iput-short v0, v1, Lcom/dchoc/spriteobject/AnimationFrame;->mNestingsIndex:S

    if-eqz v7, :cond_b

    if-eqz v17, :cond_b

    invoke-virtual {v7}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v18

    move/from16 v0, v18

    int-to-float v0, v0

    move/from16 v18, v0

    mul-float v18, v18, v2

    move/from16 v0, v18

    float-to-int v0, v0

    move/from16 v18, v0

    invoke-virtual/range {v17 .. v17}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v19

    sub-int v18, v18, v19

    div-int/lit8 v18, v18, 0x2

    invoke-virtual {v7}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v7

    int-to-float v7, v7

    mul-float/2addr v7, v2

    float-to-int v7, v7

    invoke-virtual/range {v17 .. v17}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v17

    sub-int v7, v7, v17

    div-int/lit8 v7, v7, 0x2

    move/from16 v0, v18

    int-to-float v0, v0

    move/from16 v17, v0

    add-float v5, v5, v17

    int-to-float v7, v7

    add-float/2addr v4, v7

    :cond_b
    add-int/lit8 v3, v3, 0x1

    goto :goto_3

    :cond_c
    move/from16 v0, p4

    invoke-virtual {v6, v0}, Lcom/dchoc/spriteobject/SpriteObject;->setElapsedTime(I)V

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/dchoc/spriteobject/AnimationFrame;->mParentAnimation:Lcom/dchoc/spriteobject/Animation;

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/Animation;->isCustomScale()Z

    move-result v3

    if-eqz v3, :cond_d

    invoke-static {}, Lcom/dchoc/opengl/OGL;->getScaleX()F

    move-result v3

    invoke-static {}, Lcom/dchoc/opengl/OGL;->getScaleY()F

    move-result v7

    invoke-static {}, Lcom/dchoc/opengl/OGL;->pushParameters()Lcom/dchoc/opengl/OGLParameters;

    div-float/2addr v3, v2

    div-float v2, v7, v2

    invoke-static {v3, v2}, Lcom/dchoc/opengl/OGL;->setScale(FF)V

    :cond_d
    move/from16 v0, p3

    invoke-virtual {v6, v5, v4, v0}, Lcom/dchoc/spriteobject/SpriteObject;->draw(FFI)V

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/dchoc/spriteobject/AnimationFrame;->mParentAnimation:Lcom/dchoc/spriteobject/Animation;

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/Animation;->isCustomScale()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-static {}, Lcom/dchoc/opengl/OGL;->popParameters()V

    goto/16 :goto_1

    :cond_e
    const/16 v4, 0xa

    if-ne v3, v4, :cond_10

    const/4 v2, 0x1

    aget v2, v7, v2

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/dchoc/spriteobject/AnimationFrame;->mParticleEmitter:[Lcom/dchoc/spriteobject/ParticleEmitter;

    aget-object v2, v3, v2

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/ParticleEmitter;->isDynamicEmitterPosition()Z

    move-result v3

    if-eqz v3, :cond_f

    move/from16 v0, p1

    float-to-int v3, v0

    move/from16 v0, p2

    float-to-int v4, v0

    move/from16 v0, p4

    invoke-virtual {v2, v0, v3, v4}, Lcom/dchoc/spriteobject/ParticleEmitter;->setElapsedTime(III)V

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Lcom/dchoc/spriteobject/ParticleEmitter;->render(II)V

    goto/16 :goto_1

    :cond_f
    const/4 v3, 0x0

    const/4 v4, 0x0

    move/from16 v0, p4

    invoke-virtual {v2, v0, v3, v4}, Lcom/dchoc/spriteobject/ParticleEmitter;->setElapsedTime(III)V

    move/from16 v0, p1

    float-to-int v3, v0

    move/from16 v0, p2

    float-to-int v4, v0

    invoke-virtual {v2, v3, v4}, Lcom/dchoc/spriteobject/ParticleEmitter;->render(II)V

    goto/16 :goto_1

    :cond_10
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/dchoc/spriteobject/AnimationFrame;->mParentAnimation:Lcom/dchoc/spriteobject/Animation;

    invoke-virtual {v4}, Lcom/dchoc/spriteobject/Animation;->isCustomScale()Z

    move-result v4

    if-eqz v4, :cond_11

    invoke-static {}, Lcom/dchoc/opengl/OGL;->getScaleX()F

    move-result v4

    invoke-static {}, Lcom/dchoc/opengl/OGL;->getScaleY()F

    move-result v5

    invoke-static {}, Lcom/dchoc/opengl/OGL;->pushParameters()Lcom/dchoc/opengl/OGLParameters;

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/dchoc/spriteobject/AnimationFrame;->mParentAnimation:Lcom/dchoc/spriteobject/Animation;

    invoke-virtual {v6}, Lcom/dchoc/spriteobject/Animation;->getCustomScaleValue()F

    move-result v6

    div-float/2addr v4, v6

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/dchoc/spriteobject/AnimationFrame;->mParentAnimation:Lcom/dchoc/spriteobject/Animation;

    invoke-virtual {v6}, Lcom/dchoc/spriteobject/Animation;->getCustomScaleValue()F

    move-result v6

    div-float/2addr v5, v6

    invoke-static {v4, v5}, Lcom/dchoc/opengl/OGL;->setScale(FF)V

    :cond_11
    const/4 v4, 0x1

    aget v4, v7, v4

    invoke-static {v4}, Lcom/dchoc/opengl/OGL;->setColorRGB(I)V

    const/4 v4, 0x4

    if-ne v3, v4, :cond_13

    const/4 v2, 0x2

    aget v2, v7, v2

    const/4 v3, 0x3

    aget v3, v7, v3

    const/4 v4, 0x4

    aget v4, v7, v4

    const/4 v5, 0x5

    aget v5, v7, v5

    invoke-static {v2, v3, v4, v5}, Lcom/dchoc/opengl/OGL;->drawLine(IIII)V

    :cond_12
    :goto_4
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/dchoc/spriteobject/AnimationFrame;->mParentAnimation:Lcom/dchoc/spriteobject/Animation;

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/Animation;->isCustomScale()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-static {}, Lcom/dchoc/opengl/OGL;->popParameters()V

    goto/16 :goto_1

    :cond_13
    const/4 v4, 0x3

    if-eq v3, v4, :cond_14

    const/4 v4, 0x2

    if-eq v3, v4, :cond_14

    const/4 v4, 0x5

    if-ne v3, v4, :cond_18

    :cond_14
    const/4 v2, 0x2

    aget v2, v7, v2

    const/4 v4, 0x3

    aget v4, v7, v4

    const/4 v5, 0x4

    aget v5, v7, v5

    const/4 v6, 0x5

    aget v6, v7, v6

    const/4 v7, 0x1

    move/from16 v0, p3

    if-ne v0, v7, :cond_15

    if-eqz v2, :cond_15

    neg-int v2, v2

    sub-int/2addr v2, v5

    :cond_15
    const/4 v7, 0x3

    if-ne v3, v7, :cond_16

    invoke-static {v2, v4, v5, v6}, Lcom/dchoc/opengl/OGL;->drawRect(IIII)V

    goto :goto_4

    :cond_16
    const/4 v7, 0x2

    if-ne v3, v7, :cond_17

    invoke-static {v2, v4, v5, v6}, Lcom/dchoc/opengl/OGL;->fillRect(IIII)V

    goto :goto_4

    :cond_17
    const/4 v7, 0x5

    if-ne v3, v7, :cond_12

    invoke-static {v2, v4, v5, v6}, Lcom/dchoc/opengl/OGL;->fillEllipse(IIII)V

    goto :goto_4

    :cond_18
    const/4 v4, 0x6

    if-ne v3, v4, :cond_19

    const/4 v3, 0x2

    aget v3, v7, v3

    move/from16 v0, p3

    invoke-static {v3, v2, v0}, Lcom/dchoc/opengl/OGL;->fillPolygon(I[FI)V

    goto :goto_4

    :cond_19
    const/4 v3, 0x2

    aget v3, v7, v3

    move/from16 v0, p3

    invoke-static {v3, v2, v0}, Lcom/dchoc/opengl/OGL;->fillBezier(I[FI)V

    goto :goto_4

    :cond_1a
    if-eqz v12, :cond_1b

    invoke-static {v11, v10, v9, v8}, Lcom/dchoc/opengl/OGL;->setClip(IIII)V

    :cond_1b
    invoke-static {v14, v15}, Lcom/dchoc/opengl/OGL;->setPivot(FF)V

    return-void
.end method

.method public freeFrameBufferResources()V
    .locals 1

    iget-object v0, p0, Lcom/dchoc/spriteobject/AnimationFrame;->mFrameBuffer:Lcom/dchoc/toolkit/DChocImage;

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/dchoc/spriteobject/AnimationFrame;->mFrameBuffer:Lcom/dchoc/toolkit/DChocImage;

    :cond_0
    return-void
.end method

.method public getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;
    .locals 2

    iget-object v0, p0, Lcom/dchoc/spriteobject/AnimationFrame;->mCollisionBox:[Lcom/dchoc/spriteobject/CollisionBox;

    array-length v0, v0

    :cond_0
    add-int/lit8 v0, v0, -0x1

    if-ltz v0, :cond_1

    iget-object v1, p0, Lcom/dchoc/spriteobject/AnimationFrame;->mCollisionBox:[Lcom/dchoc/spriteobject/CollisionBox;

    aget-object v1, v1, v0

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/CollisionBox;->getId()I

    move-result v1

    if-ne v1, p1, :cond_0

    iget-object v1, p0, Lcom/dchoc/spriteobject/AnimationFrame;->mCollisionBox:[Lcom/dchoc/spriteobject/CollisionBox;

    aget-object v0, v1, v0

    :goto_0
    return-object v0

    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public getCollisionBoxes()[Lcom/dchoc/spriteobject/CollisionBox;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/spriteobject/AnimationFrame;->mCollisionBox:[Lcom/dchoc/spriteobject/CollisionBox;

    return-object v0
.end method

.method public getCollisionPolygon()[F
    .locals 2

    iget v0, p0, Lcom/dchoc/spriteobject/AnimationFrame;->mCollisionPolygon:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    const/4 v0, 0x0

    :goto_0
    return-object v0

    :cond_0
    iget-object v0, p0, Lcom/dchoc/spriteobject/AnimationFrame;->mPolygon:[[F

    iget v1, p0, Lcom/dchoc/spriteobject/AnimationFrame;->mCollisionPolygon:I

    aget-object v0, v0, v1

    goto :goto_0
.end method

.method public getHeight()I
    .locals 1

    iget v0, p0, Lcom/dchoc/spriteobject/AnimationFrame;->mHeight:I

    return v0
.end method

.method public getParticleEmitter(I)Lcom/dchoc/spriteobject/ParticleEmitter;
    .locals 2

    iget-object v0, p0, Lcom/dchoc/spriteobject/AnimationFrame;->mParticleEmitter:[Lcom/dchoc/spriteobject/ParticleEmitter;

    array-length v0, v0

    :cond_0
    add-int/lit8 v0, v0, -0x1

    if-ltz v0, :cond_1

    iget-object v1, p0, Lcom/dchoc/spriteobject/AnimationFrame;->mParticleEmitter:[Lcom/dchoc/spriteobject/ParticleEmitter;

    aget-object v1, v1, v0

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/ParticleEmitter;->getId()I

    move-result v1

    if-ne v1, p1, :cond_0

    iget-object v1, p0, Lcom/dchoc/spriteobject/AnimationFrame;->mParticleEmitter:[Lcom/dchoc/spriteobject/ParticleEmitter;

    aget-object v0, v1, v0

    :goto_0
    return-object v0

    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public getParticleEmitters()[Lcom/dchoc/spriteobject/ParticleEmitter;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/spriteobject/AnimationFrame;->mParticleEmitter:[Lcom/dchoc/spriteobject/ParticleEmitter;

    return-object v0
.end method

.method public getPolygons()[[F
    .locals 1

    iget-object v0, p0, Lcom/dchoc/spriteobject/AnimationFrame;->mPolygon:[[F

    return-object v0
.end method

.method public getRenderables()[[I
    .locals 1

    iget-object v0, p0, Lcom/dchoc/spriteobject/AnimationFrame;->mRenderable:[[I

    return-object v0
.end method

.method public getTextures([Lcom/dchoc/opengl/OGLRegion;)I
    .locals 8

    const/4 v1, 0x0

    if-eqz p1, :cond_3

    array-length v0, p1

    :goto_0
    iget-object v2, p0, Lcom/dchoc/spriteobject/AnimationFrame;->mRenderable:[[I

    array-length v4, v2

    move v3, v1

    move v2, v1

    :goto_1
    if-ge v3, v4, :cond_2

    iget-object v5, p0, Lcom/dchoc/spriteobject/AnimationFrame;->mRenderable:[[I

    aget-object v5, v5, v3

    aget v6, v5, v1

    const/4 v7, 0x1

    if-ne v6, v7, :cond_1

    if-ge v2, v0, :cond_0

    const/4 v6, 0x3

    aget v5, v5, v6

    invoke-static {v5}, Lcom/dchoc/spriteobject/DavinciUtilities;->getImageFromCache(I)Lcom/dchoc/opengl/OGLRegion;

    move-result-object v5

    aput-object v5, p1, v2

    :cond_0
    add-int/lit8 v2, v2, 0x1

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_2
    return v2

    :cond_3
    move v0, v1

    goto :goto_0
.end method

.method public getWidth()I
    .locals 1

    iget v0, p0, Lcom/dchoc/spriteobject/AnimationFrame;->mWidth:I

    return v0
.end method

.method public hasNestedAnimations()Z
    .locals 5

    const/4 v0, 0x0

    invoke-virtual {p0}, Lcom/dchoc/spriteobject/AnimationFrame;->getRenderables()[[I

    move-result-object v2

    array-length v1, v2

    :cond_0
    add-int/lit8 v1, v1, -0x1

    if-ltz v1, :cond_1

    aget-object v3, v2, v1

    aget v3, v3, v0

    const/16 v4, 0x9

    if-ne v3, v4, :cond_0

    const/4 v0, 0x1

    :cond_1
    return v0
.end method

.method public loadFrameData(Lcom/dchoc/toolkit/IByteArray;ZZF)Z
    .locals 15
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v7, 0x1

    if-eqz p2, :cond_2

    invoke-interface/range {p1 .. p1}, Lcom/dchoc/toolkit/IByteArray;->readUnsignedByte()I

    move-result v1

    iput v1, p0, Lcom/dchoc/spriteobject/AnimationFrame;->mWidth:I

    invoke-interface/range {p1 .. p1}, Lcom/dchoc/toolkit/IByteArray;->readUnsignedByte()I

    move-result v1

    iput v1, p0, Lcom/dchoc/spriteobject/AnimationFrame;->mHeight:I

    :goto_0
    iget v1, p0, Lcom/dchoc/spriteobject/AnimationFrame;->mWidth:I

    int-to-float v1, v1

    mul-float v1, v1, p4

    float-to-int v1, v1

    iput v1, p0, Lcom/dchoc/spriteobject/AnimationFrame;->mWidth:I

    iget v1, p0, Lcom/dchoc/spriteobject/AnimationFrame;->mHeight:I

    int-to-float v1, v1

    mul-float v1, v1, p4

    float-to-int v1, v1

    iput v1, p0, Lcom/dchoc/spriteobject/AnimationFrame;->mHeight:I

    invoke-interface/range {p1 .. p1}, Lcom/dchoc/toolkit/IByteArray;->readUnsignedByte()I

    move-result v9

    if-nez v9, :cond_3

    sget-object v1, Lcom/dchoc/spriteobject/AnimationFrame;->COLLISION_BOX_COUNT_0:[Lcom/dchoc/spriteobject/CollisionBox;

    iput-object v1, p0, Lcom/dchoc/spriteobject/AnimationFrame;->mCollisionBox:[Lcom/dchoc/spriteobject/CollisionBox;

    :cond_0
    invoke-interface/range {p1 .. p1}, Lcom/dchoc/toolkit/IByteArray;->readShort()S

    move-result v11

    if-nez v11, :cond_5

    sget-object v1, Lcom/dchoc/spriteobject/AnimationFrame;->RENDERABLE_COUNT_0:[[I

    iput-object v1, p0, Lcom/dchoc/spriteobject/AnimationFrame;->mRenderable:[[I

    sget-object v1, Lcom/dchoc/spriteobject/AnimationFrame;->POLYGON_COUNT_0:[[F

    iput-object v1, p0, Lcom/dchoc/spriteobject/AnimationFrame;->mPolygon:[[F

    :goto_1
    const/4 v1, 0x0

    move v10, v1

    :goto_2
    if-ge v10, v11, :cond_1f

    const/4 v2, 0x0

    const/4 v8, 0x0

    invoke-interface/range {p1 .. p1}, Lcom/dchoc/toolkit/IByteArray;->readUnsignedByte()I

    move-result v12

    const/4 v1, 0x1

    if-ne v12, v1, :cond_8

    const/4 v1, 0x5

    new-array v9, v1, [I

    if-eqz p2, :cond_6

    const/4 v1, 0x1

    invoke-interface/range {p1 .. p1}, Lcom/dchoc/toolkit/IByteArray;->readByte()B

    move-result v2

    aput v2, v9, v1

    const/4 v1, 0x2

    invoke-interface/range {p1 .. p1}, Lcom/dchoc/toolkit/IByteArray;->readByte()B

    move-result v2

    aput v2, v9, v1

    :goto_3
    invoke-interface/range {p1 .. p1}, Lcom/dchoc/toolkit/IByteArray;->readUnsignedByte()I

    move-result v1

    shr-int/lit8 v2, v1, 0x4

    add-int/lit8 v4, v2, 0x1

    and-int/lit8 v3, v1, 0xf

    invoke-interface/range {p1 .. p1}, Lcom/dchoc/toolkit/IByteArray;->readInt()I

    move-result v1

    invoke-interface/range {p1 .. p1}, Lcom/dchoc/toolkit/IByteArray;->readUnsignedByte()I

    move-result v2

    sget-object v6, Lcom/dchoc/spriteobject/AnimationFrame;->smImageCacheReturnValue:[I

    move/from16 v5, p3

    invoke-static/range {v1 .. v6}, Lcom/dchoc/spriteobject/DavinciUtilities;->loadImageIntoCache(IIIIZ[I)Z

    move-result v1

    if-eqz v1, :cond_7

    const/4 v1, 0x3

    sget-object v2, Lcom/dchoc/spriteobject/AnimationFrame;->smImageCacheReturnValue:[I

    const/4 v3, 0x0

    aget v2, v2, v3

    aput v2, v9, v1

    const/4 v1, 0x4

    sget-object v2, Lcom/dchoc/spriteobject/AnimationFrame;->smImageCacheReturnValue:[I

    const/4 v3, 0x1

    aget v2, v2, v3

    aput v2, v9, v1

    move v1, v7

    :goto_4
    move-object v2, v9

    move v7, v1

    :goto_5
    const/4 v1, 0x0

    aput v12, v2, v1

    iget-object v1, p0, Lcom/dchoc/spriteobject/AnimationFrame;->mRenderable:[[I

    aput-object v2, v1, v10

    iget-object v1, p0, Lcom/dchoc/spriteobject/AnimationFrame;->mPolygon:[[F

    aput-object v8, v1, v10

    if-eqz v8, :cond_1

    iput v10, p0, Lcom/dchoc/spriteobject/AnimationFrame;->mCollisionPolygon:I

    :cond_1
    add-int/lit8 v1, v10, 0x1

    move v10, v1

    goto :goto_2

    :cond_2
    invoke-interface/range {p1 .. p1}, Lcom/dchoc/toolkit/IByteArray;->readShort()S

    move-result v1

    iput v1, p0, Lcom/dchoc/spriteobject/AnimationFrame;->mWidth:I

    invoke-interface/range {p1 .. p1}, Lcom/dchoc/toolkit/IByteArray;->readShort()S

    move-result v1

    iput v1, p0, Lcom/dchoc/spriteobject/AnimationFrame;->mHeight:I

    goto/16 :goto_0

    :cond_3
    new-array v1, v9, [Lcom/dchoc/spriteobject/CollisionBox;

    iput-object v1, p0, Lcom/dchoc/spriteobject/AnimationFrame;->mCollisionBox:[Lcom/dchoc/spriteobject/CollisionBox;

    const/4 v1, 0x0

    move v8, v1

    :goto_6
    if-ge v8, v9, :cond_0

    invoke-interface/range {p1 .. p1}, Lcom/dchoc/toolkit/IByteArray;->readUnsignedByte()I

    move-result v6

    if-eqz p2, :cond_4

    invoke-interface/range {p1 .. p1}, Lcom/dchoc/toolkit/IByteArray;->readByte()B

    move-result v4

    invoke-interface/range {p1 .. p1}, Lcom/dchoc/toolkit/IByteArray;->readByte()B

    move-result v3

    invoke-interface/range {p1 .. p1}, Lcom/dchoc/toolkit/IByteArray;->readUnsignedByte()I

    move-result v2

    invoke-interface/range {p1 .. p1}, Lcom/dchoc/toolkit/IByteArray;->readUnsignedByte()I

    move-result v1

    move v14, v2

    move v2, v4

    move v4, v14

    :goto_7
    int-to-float v2, v2

    mul-float v2, v2, p4

    float-to-int v2, v2

    int-to-float v3, v3

    mul-float v3, v3, p4

    float-to-int v3, v3

    int-to-float v4, v4

    mul-float v4, v4, p4

    float-to-int v4, v4

    int-to-float v1, v1

    mul-float v1, v1, p4

    float-to-int v5, v1

    iget-object v10, p0, Lcom/dchoc/spriteobject/AnimationFrame;->mCollisionBox:[Lcom/dchoc/spriteobject/CollisionBox;

    new-instance v1, Lcom/dchoc/spriteobject/CollisionBox;

    invoke-direct/range {v1 .. v6}, Lcom/dchoc/spriteobject/CollisionBox;-><init>(IIIII)V

    aput-object v1, v10, v8

    add-int/lit8 v1, v8, 0x1

    move v8, v1

    goto :goto_6

    :cond_4
    invoke-interface/range {p1 .. p1}, Lcom/dchoc/toolkit/IByteArray;->readShort()S

    move-result v4

    invoke-interface/range {p1 .. p1}, Lcom/dchoc/toolkit/IByteArray;->readShort()S

    move-result v3

    invoke-interface/range {p1 .. p1}, Lcom/dchoc/toolkit/IByteArray;->readShort()S

    move-result v2

    invoke-interface/range {p1 .. p1}, Lcom/dchoc/toolkit/IByteArray;->readShort()S

    move-result v1

    move v14, v2

    move v2, v4

    move v4, v14

    goto :goto_7

    :cond_5
    new-array v1, v11, [[I

    iput-object v1, p0, Lcom/dchoc/spriteobject/AnimationFrame;->mRenderable:[[I

    new-array v1, v11, [[F

    iput-object v1, p0, Lcom/dchoc/spriteobject/AnimationFrame;->mPolygon:[[F

    goto/16 :goto_1

    :cond_6
    const/4 v1, 0x1

    invoke-interface/range {p1 .. p1}, Lcom/dchoc/toolkit/IByteArray;->readShort()S

    move-result v2

    aput v2, v9, v1

    const/4 v1, 0x2

    invoke-interface/range {p1 .. p1}, Lcom/dchoc/toolkit/IByteArray;->readShort()S

    move-result v2

    aput v2, v9, v1

    goto/16 :goto_3

    :cond_7
    const/4 v1, 0x0

    goto/16 :goto_4

    :cond_8
    const/16 v1, 0x9

    if-ne v12, v1, :cond_a

    const/4 v1, 0x5

    new-array v2, v1, [I

    if-eqz p2, :cond_9

    const/4 v1, 0x1

    invoke-interface/range {p1 .. p1}, Lcom/dchoc/toolkit/IByteArray;->readByte()B

    move-result v3

    aput v3, v2, v1

    const/4 v1, 0x2

    invoke-interface/range {p1 .. p1}, Lcom/dchoc/toolkit/IByteArray;->readByte()B

    move-result v3

    aput v3, v2, v1

    :goto_8
    invoke-interface/range {p1 .. p1}, Lcom/dchoc/toolkit/IByteArray;->readUnsignedByte()I

    invoke-interface/range {p1 .. p1}, Lcom/dchoc/toolkit/IByteArray;->readInt()I

    move-result v1

    const/4 v3, 0x4

    iget-object v4, p0, Lcom/dchoc/spriteobject/AnimationFrame;->mParentAnimation:Lcom/dchoc/spriteobject/Animation;

    invoke-virtual {v4}, Lcom/dchoc/spriteobject/Animation;->getGfxProfile()I

    move-result v4

    iget-object v5, p0, Lcom/dchoc/spriteobject/AnimationFrame;->mParentAnimation:Lcom/dchoc/spriteobject/Animation;

    invoke-virtual {v5}, Lcom/dchoc/spriteobject/Animation;->getCustomScaleValue()F

    move-result v5

    move/from16 v0, p3

    invoke-static {v1, v0, v4, v5}, Lcom/dchoc/spriteobject/DavinciUtilities;->loadAnimationIntoCache(IZIF)I

    move-result v1

    aput v1, v2, v3

    iget-object v1, p0, Lcom/dchoc/spriteobject/AnimationFrame;->mParentAnimation:Lcom/dchoc/spriteobject/Animation;

    const/4 v3, 0x4

    aget v3, v2, v3

    invoke-static {v3}, Lcom/dchoc/spriteobject/DavinciUtilities;->getSpriteObjectFromCache(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v3

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/SpriteObject;->getBundleDependencies()[I

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/dchoc/spriteobject/Animation;->addAsBundleListener([I)V

    goto/16 :goto_5

    :cond_9
    const/4 v1, 0x1

    invoke-interface/range {p1 .. p1}, Lcom/dchoc/toolkit/IByteArray;->readShort()S

    move-result v3

    aput v3, v2, v1

    const/4 v1, 0x2

    invoke-interface/range {p1 .. p1}, Lcom/dchoc/toolkit/IByteArray;->readShort()S

    move-result v3

    aput v3, v2, v1

    goto :goto_8

    :cond_a
    const/4 v1, 0x7

    if-ne v12, v1, :cond_c

    const/4 v1, 0x5

    new-array v2, v1, [I

    if-eqz p2, :cond_b

    const/4 v1, 0x1

    invoke-interface/range {p1 .. p1}, Lcom/dchoc/toolkit/IByteArray;->readByte()B

    move-result v3

    aput v3, v2, v1

    const/4 v1, 0x2

    invoke-interface/range {p1 .. p1}, Lcom/dchoc/toolkit/IByteArray;->readByte()B

    move-result v3

    aput v3, v2, v1

    const/4 v1, 0x3

    invoke-interface/range {p1 .. p1}, Lcom/dchoc/toolkit/IByteArray;->readUnsignedByte()I

    move-result v3

    aput v3, v2, v1

    const/4 v1, 0x4

    invoke-interface/range {p1 .. p1}, Lcom/dchoc/toolkit/IByteArray;->readUnsignedByte()I

    move-result v3

    aput v3, v2, v1

    goto/16 :goto_5

    :cond_b
    const/4 v1, 0x1

    invoke-interface/range {p1 .. p1}, Lcom/dchoc/toolkit/IByteArray;->readShort()S

    move-result v3

    aput v3, v2, v1

    const/4 v1, 0x2

    invoke-interface/range {p1 .. p1}, Lcom/dchoc/toolkit/IByteArray;->readShort()S

    move-result v3

    aput v3, v2, v1

    const/4 v1, 0x3

    invoke-interface/range {p1 .. p1}, Lcom/dchoc/toolkit/IByteArray;->readShort()S

    move-result v3

    aput v3, v2, v1

    const/4 v1, 0x4

    invoke-interface/range {p1 .. p1}, Lcom/dchoc/toolkit/IByteArray;->readShort()S

    move-result v3

    aput v3, v2, v1

    goto/16 :goto_5

    :cond_c
    const/16 v1, 0xa

    if-ne v12, v1, :cond_17

    invoke-interface/range {p1 .. p1}, Lcom/dchoc/toolkit/IByteArray;->readShort()S

    move-result v2

    add-int/lit8 v1, v2, 0x3

    new-array v3, v1, [I

    const/4 v1, 0x2

    aput v2, v3, v1

    new-array v4, v2, [Lcom/dchoc/spriteobject/SpriteObject;

    const/4 v1, 0x0

    :goto_9
    if-ge v1, v2, :cond_d

    invoke-interface/range {p1 .. p1}, Lcom/dchoc/toolkit/IByteArray;->readInt()I

    move-result v5

    iget-object v6, p0, Lcom/dchoc/spriteobject/AnimationFrame;->mParentAnimation:Lcom/dchoc/spriteobject/Animation;

    invoke-virtual {v6}, Lcom/dchoc/spriteobject/Animation;->getGfxProfile()I

    move-result v6

    iget-object v9, p0, Lcom/dchoc/spriteobject/AnimationFrame;->mParentAnimation:Lcom/dchoc/spriteobject/Animation;

    invoke-virtual {v9}, Lcom/dchoc/spriteobject/Animation;->getCustomScaleValue()F

    move-result v9

    move/from16 v0, p3

    invoke-static {v5, v0, v6, v9}, Lcom/dchoc/spriteobject/DavinciUtilities;->loadAnimationIntoCache(IZIF)I

    move-result v5

    add-int/lit8 v6, v1, 0x3

    aput v5, v3, v6

    invoke-static {v5}, Lcom/dchoc/spriteobject/DavinciUtilities;->getSpriteObjectFromCache(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v5

    aput-object v5, v4, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_9

    :cond_d
    if-eqz p2, :cond_10

    invoke-interface/range {p1 .. p1}, Lcom/dchoc/toolkit/IByteArray;->readByte()B

    move-result v2

    invoke-interface/range {p1 .. p1}, Lcom/dchoc/toolkit/IByteArray;->readByte()B

    move-result v5

    invoke-interface/range {p1 .. p1}, Lcom/dchoc/toolkit/IByteArray;->readUnsignedByte()I

    move-result v6

    invoke-interface/range {p1 .. p1}, Lcom/dchoc/toolkit/IByteArray;->readUnsignedByte()I

    move-result v9

    new-instance v1, Lcom/dchoc/spriteobject/ParticleEmitter;

    invoke-direct {v1, v2, v5, v6, v9}, Lcom/dchoc/spriteobject/ParticleEmitter;-><init>(IIII)V

    :goto_a
    invoke-virtual {v1, v4}, Lcom/dchoc/spriteobject/ParticleEmitter;->setAnimations([Lcom/dchoc/spriteobject/SpriteObject;)V

    invoke-interface/range {p1 .. p1}, Lcom/dchoc/toolkit/IByteArray;->readByte()B

    move-result v2

    const/4 v4, 0x1

    if-ne v2, v4, :cond_11

    const/4 v2, 0x1

    :goto_b
    invoke-virtual {v1, v2}, Lcom/dchoc/spriteobject/ParticleEmitter;->setRandomizeAnimationSelection(Z)V

    invoke-interface/range {p1 .. p1}, Lcom/dchoc/toolkit/IByteArray;->readByte()B

    move-result v2

    const/4 v4, 0x1

    if-ne v2, v4, :cond_12

    const/4 v2, 0x1

    :goto_c
    invoke-virtual {v1, v2}, Lcom/dchoc/spriteobject/ParticleEmitter;->setDrawNewestParticleFirst(Z)V

    invoke-interface/range {p1 .. p1}, Lcom/dchoc/toolkit/IByteArray;->readByte()B

    move-result v2

    const/4 v4, 0x1

    if-ne v2, v4, :cond_13

    const/4 v2, 0x1

    :goto_d
    invoke-virtual {v1, v2}, Lcom/dchoc/spriteobject/ParticleEmitter;->setRandomizeParticleSpread(Z)V

    invoke-interface/range {p1 .. p1}, Lcom/dchoc/toolkit/IByteArray;->readByte()B

    move-result v2

    const/4 v4, 0x1

    if-ne v2, v4, :cond_14

    const/4 v2, 0x1

    :goto_e
    invoke-virtual {v1, v2}, Lcom/dchoc/spriteobject/ParticleEmitter;->setDynamicEmitterPosition(Z)V

    invoke-interface/range {p1 .. p1}, Lcom/dchoc/toolkit/IByteArray;->readByte()B

    move-result v2

    const/4 v4, 0x1

    if-ne v2, v4, :cond_15

    const/4 v2, 0x1

    :goto_f
    invoke-virtual {v1, v2}, Lcom/dchoc/spriteobject/ParticleEmitter;->setFixedParticleLife(Z)V

    invoke-interface/range {p1 .. p1}, Lcom/dchoc/toolkit/IByteArray;->readShort()S

    move-result v2

    invoke-virtual {v1, v2}, Lcom/dchoc/spriteobject/ParticleEmitter;->setId(I)V

    invoke-interface/range {p1 .. p1}, Lcom/dchoc/toolkit/IByteArray;->readShort()S

    move-result v2

    invoke-virtual {v1, v2}, Lcom/dchoc/spriteobject/ParticleEmitter;->setMaxParticleCount(I)V

    invoke-interface/range {p1 .. p1}, Lcom/dchoc/toolkit/IByteArray;->readShort()S

    move-result v2

    invoke-virtual {v1, v2}, Lcom/dchoc/spriteobject/ParticleEmitter;->setGravityX(I)V

    invoke-interface/range {p1 .. p1}, Lcom/dchoc/toolkit/IByteArray;->readShort()S

    move-result v2

    invoke-virtual {v1, v2}, Lcom/dchoc/spriteobject/ParticleEmitter;->setGravityY(I)V

    invoke-interface/range {p1 .. p1}, Lcom/dchoc/toolkit/IByteArray;->readShort()S

    move-result v2

    invoke-virtual {v1, v2}, Lcom/dchoc/spriteobject/ParticleEmitter;->setParticleMinAcceleration(I)V

    invoke-interface/range {p1 .. p1}, Lcom/dchoc/toolkit/IByteArray;->readShort()S

    move-result v2

    invoke-virtual {v1, v2}, Lcom/dchoc/spriteobject/ParticleEmitter;->setParticleMaxAcceleration(I)V

    invoke-interface/range {p1 .. p1}, Lcom/dchoc/toolkit/IByteArray;->readShort()S

    move-result v2

    invoke-virtual {v1, v2}, Lcom/dchoc/spriteobject/ParticleEmitter;->setParticleMinAngle(I)V

    invoke-interface/range {p1 .. p1}, Lcom/dchoc/toolkit/IByteArray;->readShort()S

    move-result v2

    invoke-virtual {v1, v2}, Lcom/dchoc/spriteobject/ParticleEmitter;->setParticleMaxAngle(I)V

    invoke-interface/range {p1 .. p1}, Lcom/dchoc/toolkit/IByteArray;->readShort()S

    move-result v2

    invoke-virtual {v1, v2}, Lcom/dchoc/spriteobject/ParticleEmitter;->setParticleSpreadStep(I)V

    invoke-interface/range {p1 .. p1}, Lcom/dchoc/toolkit/IByteArray;->readShort()S

    move-result v2

    invoke-virtual {v1, v2}, Lcom/dchoc/spriteobject/ParticleEmitter;->setParticleMinStartVelocity(I)V

    invoke-interface/range {p1 .. p1}, Lcom/dchoc/toolkit/IByteArray;->readShort()S

    move-result v2

    invoke-virtual {v1, v2}, Lcom/dchoc/spriteobject/ParticleEmitter;->setParticleMaxStartVelocity(I)V

    invoke-interface/range {p1 .. p1}, Lcom/dchoc/toolkit/IByteArray;->readShort()S

    move-result v2

    invoke-virtual {v1, v2}, Lcom/dchoc/spriteobject/ParticleEmitter;->setParticleMinEndVelocity(I)V

    invoke-interface/range {p1 .. p1}, Lcom/dchoc/toolkit/IByteArray;->readShort()S

    move-result v2

    invoke-virtual {v1, v2}, Lcom/dchoc/spriteobject/ParticleEmitter;->setParticleMaxEndVelocity(I)V

    invoke-interface/range {p1 .. p1}, Lcom/dchoc/toolkit/IByteArray;->readInt()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/dchoc/spriteobject/ParticleEmitter;->setParticleMinLife(I)V

    invoke-interface/range {p1 .. p1}, Lcom/dchoc/toolkit/IByteArray;->readInt()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/dchoc/spriteobject/ParticleEmitter;->setParticleMaxLife(I)V

    invoke-interface/range {p1 .. p1}, Lcom/dchoc/toolkit/IByteArray;->readInt()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/dchoc/spriteobject/ParticleEmitter;->setDuration(I)V

    invoke-interface/range {p1 .. p1}, Lcom/dchoc/toolkit/IByteArray;->readInt()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/dchoc/spriteobject/ParticleEmitter;->setEmissionInterval(I)V

    iget-object v2, p0, Lcom/dchoc/spriteobject/AnimationFrame;->mParticleEmitter:[Lcom/dchoc/spriteobject/ParticleEmitter;

    if-nez v2, :cond_e

    sub-int v2, v11, v10

    new-array v2, v2, [Lcom/dchoc/spriteobject/ParticleEmitter;

    iput-object v2, p0, Lcom/dchoc/spriteobject/AnimationFrame;->mParticleEmitter:[Lcom/dchoc/spriteobject/ParticleEmitter;

    :cond_e
    const/4 v2, 0x0

    :goto_10
    iget-object v4, p0, Lcom/dchoc/spriteobject/AnimationFrame;->mParticleEmitter:[Lcom/dchoc/spriteobject/ParticleEmitter;

    array-length v4, v4

    if-ge v2, v4, :cond_f

    iget-object v4, p0, Lcom/dchoc/spriteobject/AnimationFrame;->mParticleEmitter:[Lcom/dchoc/spriteobject/ParticleEmitter;

    aget-object v4, v4, v2

    if-nez v4, :cond_16

    iget-object v4, p0, Lcom/dchoc/spriteobject/AnimationFrame;->mParticleEmitter:[Lcom/dchoc/spriteobject/ParticleEmitter;

    aput-object v1, v4, v2

    const/4 v1, 0x1

    aput v2, v3, v1

    :cond_f
    move-object v2, v3

    goto/16 :goto_5

    :cond_10
    invoke-interface/range {p1 .. p1}, Lcom/dchoc/toolkit/IByteArray;->readShort()S

    move-result v2

    invoke-interface/range {p1 .. p1}, Lcom/dchoc/toolkit/IByteArray;->readShort()S

    move-result v5

    invoke-interface/range {p1 .. p1}, Lcom/dchoc/toolkit/IByteArray;->readShort()S

    move-result v6

    invoke-interface/range {p1 .. p1}, Lcom/dchoc/toolkit/IByteArray;->readShort()S

    move-result v9

    new-instance v1, Lcom/dchoc/spriteobject/ParticleEmitter;

    invoke-direct {v1, v2, v5, v6, v9}, Lcom/dchoc/spriteobject/ParticleEmitter;-><init>(IIII)V

    goto/16 :goto_a

    :cond_11
    const/4 v2, 0x0

    goto/16 :goto_b

    :cond_12
    const/4 v2, 0x0

    goto/16 :goto_c

    :cond_13
    const/4 v2, 0x0

    goto/16 :goto_d

    :cond_14
    const/4 v2, 0x0

    goto/16 :goto_e

    :cond_15
    const/4 v2, 0x0

    goto/16 :goto_f

    :cond_16
    add-int/lit8 v2, v2, 0x1

    goto :goto_10

    :cond_17
    invoke-interface/range {p1 .. p1}, Lcom/dchoc/toolkit/IByteArray;->readInt()I

    move-result v4

    const/4 v1, 0x0

    const/4 v3, 0x2

    const/16 v5, 0x8

    if-eq v12, v5, :cond_18

    const/4 v5, 0x6

    if-ne v12, v5, :cond_19

    :cond_18
    const/4 v1, 0x1

    move v14, v1

    move-object v1, v2

    move v2, v14

    :goto_11
    if-eqz p2, :cond_1d

    if-eqz v2, :cond_1a

    invoke-interface/range {p1 .. p1}, Lcom/dchoc/toolkit/IByteArray;->readUnsignedByte()I

    move-result v1

    const/4 v2, 0x3

    new-array v2, v2, [I

    const/4 v5, 0x2

    aput v1, v2, v5

    mul-int v5, v1, v3

    new-array v1, v5, [F

    const/4 v3, 0x0

    :goto_12
    if-ge v3, v5, :cond_1b

    invoke-interface/range {p1 .. p1}, Lcom/dchoc/toolkit/IByteArray;->readByte()B

    move-result v6

    int-to-float v6, v6

    iget-object v8, p0, Lcom/dchoc/spriteobject/AnimationFrame;->mParentAnimation:Lcom/dchoc/spriteobject/Animation;

    invoke-virtual {v8}, Lcom/dchoc/spriteobject/Animation;->getCustomScaleValue()F

    move-result v8

    mul-float/2addr v6, v8

    aput v6, v1, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_12

    :cond_19
    const/4 v2, 0x6

    new-array v2, v2, [I

    move v14, v1

    move-object v1, v2

    move v2, v14

    goto :goto_11

    :cond_1a
    const/4 v2, 0x2

    invoke-interface/range {p1 .. p1}, Lcom/dchoc/toolkit/IByteArray;->readByte()B

    move-result v3

    int-to-float v3, v3

    iget-object v5, p0, Lcom/dchoc/spriteobject/AnimationFrame;->mParentAnimation:Lcom/dchoc/spriteobject/Animation;

    invoke-virtual {v5}, Lcom/dchoc/spriteobject/Animation;->getCustomScaleValue()F

    move-result v5

    mul-float/2addr v3, v5

    float-to-int v3, v3

    aput v3, v1, v2

    const/4 v2, 0x3

    invoke-interface/range {p1 .. p1}, Lcom/dchoc/toolkit/IByteArray;->readByte()B

    move-result v3

    int-to-float v3, v3

    iget-object v5, p0, Lcom/dchoc/spriteobject/AnimationFrame;->mParentAnimation:Lcom/dchoc/spriteobject/Animation;

    invoke-virtual {v5}, Lcom/dchoc/spriteobject/Animation;->getCustomScaleValue()F

    move-result v5

    mul-float/2addr v3, v5

    float-to-int v3, v3

    aput v3, v1, v2

    const/4 v2, 0x4

    if-ne v12, v2, :cond_1c

    const/4 v2, 0x4

    invoke-interface/range {p1 .. p1}, Lcom/dchoc/toolkit/IByteArray;->readByte()B

    move-result v3

    int-to-float v3, v3

    iget-object v5, p0, Lcom/dchoc/spriteobject/AnimationFrame;->mParentAnimation:Lcom/dchoc/spriteobject/Animation;

    invoke-virtual {v5}, Lcom/dchoc/spriteobject/Animation;->getCustomScaleValue()F

    move-result v5

    mul-float/2addr v3, v5

    float-to-int v3, v3

    aput v3, v1, v2

    const/4 v2, 0x5

    invoke-interface/range {p1 .. p1}, Lcom/dchoc/toolkit/IByteArray;->readByte()B

    move-result v3

    int-to-float v3, v3

    iget-object v5, p0, Lcom/dchoc/spriteobject/AnimationFrame;->mParentAnimation:Lcom/dchoc/spriteobject/Animation;

    invoke-virtual {v5}, Lcom/dchoc/spriteobject/Animation;->getCustomScaleValue()F

    move-result v5

    mul-float/2addr v3, v5

    float-to-int v3, v3

    aput v3, v1, v2

    move-object v2, v1

    move-object v1, v8

    :cond_1b
    :goto_13
    const/4 v3, 0x1

    aput v4, v2, v3

    move-object v8, v1

    goto/16 :goto_5

    :cond_1c
    const/4 v2, 0x4

    invoke-interface/range {p1 .. p1}, Lcom/dchoc/toolkit/IByteArray;->readUnsignedByte()I

    move-result v3

    int-to-float v3, v3

    iget-object v5, p0, Lcom/dchoc/spriteobject/AnimationFrame;->mParentAnimation:Lcom/dchoc/spriteobject/Animation;

    invoke-virtual {v5}, Lcom/dchoc/spriteobject/Animation;->getCustomScaleValue()F

    move-result v5

    mul-float/2addr v3, v5

    float-to-int v3, v3

    aput v3, v1, v2

    const/4 v2, 0x5

    invoke-interface/range {p1 .. p1}, Lcom/dchoc/toolkit/IByteArray;->readUnsignedByte()I

    move-result v3

    int-to-float v3, v3

    iget-object v5, p0, Lcom/dchoc/spriteobject/AnimationFrame;->mParentAnimation:Lcom/dchoc/spriteobject/Animation;

    invoke-virtual {v5}, Lcom/dchoc/spriteobject/Animation;->getCustomScaleValue()F

    move-result v5

    mul-float/2addr v3, v5

    float-to-int v3, v3

    aput v3, v1, v2

    move-object v2, v1

    move-object v1, v8

    goto :goto_13

    :cond_1d
    const/4 v5, 0x4

    const/4 v6, 0x2

    if-eqz v2, :cond_1e

    invoke-interface/range {p1 .. p1}, Lcom/dchoc/toolkit/IByteArray;->readUnsignedByte()I

    move-result v1

    const/4 v2, 0x3

    new-array v2, v2, [I

    const/4 v5, 0x2

    aput v1, v2, v5

    mul-int v5, v1, v3

    new-array v1, v5, [F

    const/4 v3, 0x0

    :goto_14
    if-ge v3, v5, :cond_1b

    invoke-interface/range {p1 .. p1}, Lcom/dchoc/toolkit/IByteArray;->readShort()S

    move-result v6

    int-to-float v6, v6

    iget-object v8, p0, Lcom/dchoc/spriteobject/AnimationFrame;->mParentAnimation:Lcom/dchoc/spriteobject/Animation;

    invoke-virtual {v8}, Lcom/dchoc/spriteobject/Animation;->getCustomScaleValue()F

    move-result v8

    mul-float/2addr v6, v8

    aput v6, v1, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_14

    :cond_1e
    const/4 v2, 0x0

    :goto_15
    if-ge v2, v5, :cond_20

    add-int v3, v6, v2

    invoke-interface/range {p1 .. p1}, Lcom/dchoc/toolkit/IByteArray;->readShort()S

    move-result v9

    int-to-float v9, v9

    iget-object v13, p0, Lcom/dchoc/spriteobject/AnimationFrame;->mParentAnimation:Lcom/dchoc/spriteobject/Animation;

    invoke-virtual {v13}, Lcom/dchoc/spriteobject/Animation;->getCustomScaleValue()F

    move-result v13

    mul-float/2addr v9, v13

    float-to-int v9, v9

    aput v9, v1, v3

    add-int/lit8 v2, v2, 0x1

    goto :goto_15

    :cond_1f
    return v7

    :cond_20
    move-object v2, v1

    move-object v1, v8

    goto :goto_13
.end method

.method public resetNestingsIndex()V
    .locals 1

    const/4 v0, 0x0

    iput-short v0, p0, Lcom/dchoc/spriteobject/AnimationFrame;->mNestingsIndex:S

    return-void
.end method

.method public setHeight(I)V
    .locals 0

    iput p1, p0, Lcom/dchoc/spriteobject/AnimationFrame;->mHeight:I

    return-void
.end method

.method public setParentAnimRid(I)V
    .locals 0

    iput p1, p0, Lcom/dchoc/spriteobject/AnimationFrame;->mParentAnimRid:I

    return-void
.end method

.method public setWidth(I)V
    .locals 0

    iput p1, p0, Lcom/dchoc/spriteobject/AnimationFrame;->mWidth:I

    return-void
.end method
