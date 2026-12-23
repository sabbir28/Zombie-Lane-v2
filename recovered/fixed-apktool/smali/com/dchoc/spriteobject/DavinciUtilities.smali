.class public Lcom/dchoc/spriteobject/DavinciUtilities;
.super Ljava/lang/Object;


# static fields
.field public static final ADDITIONAL_TEXTURE_CAPACITY:I = 0x20

.field public static final BILINEAR_ACCURACY:I = 0x8

.field private static final BREW_TRANSPARENCY:Z = false

.field public static final BUNDLE_PACK_BIT:I = 0x14

.field public static final BUNDLE_PREFIX:Ljava/lang/String; = "bundle_"

.field public static final BUNDLE_STATE_LOADED:I = 0x2

.field public static final BUNDLE_STATE_LOCAL:I = 0x1

.field public static final BUNDLE_STATE_SERVER:I = 0x0

.field public static final BUNDLE_TYPE_LOCAL:B = 0x0t

.field public static final BUNDLE_TYPE_SERVER:B = 0x1t

.field private static final DEBUG_TEXTURE_CONFIG:Z = true

.field public static final ENABLE_CLIP_RECTS:Z = true

.field public static final ENABLE_COLLISION_BOXES:Z = true

.field public static final ENABLE_FILLED_CIRCLES:Z = true

.field public static final ENABLE_FILLED_POLYGONS:Z = true

.field public static final ENABLE_FILLED_RECTS:Z = true

.field public static final ENABLE_LINES:Z = true

.field public static final ENABLE_NESTED_ANIMATIONS:Z = true

.field public static final ENABLE_PARTICLE_EMITTERS:Z = true

.field public static final ENABLE_RECTS:Z = true

.field private static final IMAGE_HANDLE_SIZE:I = 0x5

.field private static final IMAGE_NOT_IN_TEXTURE_PACK:I = -0x1

.field private static final INITIAL_SIZE:I = 0xff0

.field public static final INVALID_TEXTURE:I = -0x1

.field public static final NO_SCALING:I = 0x400

.field public static final PIXELS_24BIT:I = 0xfe

.field public static final PIXELS_32BIT:I = 0xff

.field public static final PIXELS_INDEXED:I = -0x1

.field private static final PIXELS_RAW_FORMAT:I = 0xfd

.field public static final PROFILE_DEFAULT:I = 0x0

.field public static final PROFILE_HD:I = 0x2

.field public static final PROFILE_SD:I = 0x1

.field public static final RENDERABLE_PARAM_TYPE:I = 0x0

.field public static final RENDERABLE_PRIMITIVE_PARAM_COLOR:I = 0x1

.field public static final RENDERABLE_PRIMITIVE_PARAM_HEIGHT:I = 0x5

.field public static final RENDERABLE_PRIMITIVE_PARAM_WIDTH:I = 0x4

.field public static final RENDERABLE_PRIMITIVE_PARAM_X:I = 0x2

.field public static final RENDERABLE_PRIMITIVE_PARAM_Y:I = 0x3

.field public static final RENDERABLE_TYPE_ANIM_PARAM_ID:I = 0x4

.field public static final RENDERABLE_TYPE_ANIM_PARAM_LOOP:I = 0x3

.field public static final RENDERABLE_TYPE_ANIM_PARAM_X:I = 0x1

.field public static final RENDERABLE_TYPE_ANIM_PARAM_Y:I = 0x2

.field public static final RENDERABLE_TYPE_BEZIER:I = 0x8

.field public static final RENDERABLE_TYPE_CLIP_RECT:I = 0x7

.field public static final RENDERABLE_TYPE_CLIP_RECT_HEIGHT:I = 0x4

.field public static final RENDERABLE_TYPE_CLIP_RECT_WIDTH:I = 0x3

.field public static final RENDERABLE_TYPE_CLIP_RECT_X:I = 0x1

.field public static final RENDERABLE_TYPE_CLIP_RECT_Y:I = 0x2

.field public static final RENDERABLE_TYPE_FILLEDCIRCLE:I = 0x5

.field public static final RENDERABLE_TYPE_FILLEDRECT:I = 0x2

.field public static final RENDERABLE_TYPE_IMAGE:I = 0x1

.field public static final RENDERABLE_TYPE_IMAGE_PARAM_ID:I = 0x3

.field public static final RENDERABLE_TYPE_IMAGE_PARAM_TRANSFORMATION:I = 0x4

.field public static final RENDERABLE_TYPE_IMAGE_PARAM_X:I = 0x1

.field public static final RENDERABLE_TYPE_IMAGE_PARAM_Y:I = 0x2

.field public static final RENDERABLE_TYPE_LINE:I = 0x4

.field public static final RENDERABLE_TYPE_LINE_X1:I = 0x2

.field public static final RENDERABLE_TYPE_LINE_X2:I = 0x4

.field public static final RENDERABLE_TYPE_LINE_Y1:I = 0x3

.field public static final RENDERABLE_TYPE_LINE_Y2:I = 0x5

.field public static final RENDERABLE_TYPE_NESTED_ANIMATION:I = 0x9

.field public static final RENDERABLE_TYPE_PARTICLE_EMITTER:I = 0xa

.field public static final RENDERABLE_TYPE_PARTICLE_EMITTER_PARAM_ANIM_COUNT:I = 0x2

.field public static final RENDERABLE_TYPE_PARTICLE_EMITTER_PARAM_ANIM_DATA:I = 0x3

.field public static final RENDERABLE_TYPE_PARTICLE_EMITTER_PARAM_INDEX:I = 0x1

.field public static final RENDERABLE_TYPE_POLYGON:I = 0x6

.field public static final RENDERABLE_TYPE_RECT:I = 0x3

.field public static final SCALE_ACCURACY:I = 0xa

.field private static final SCALING_BIT:I = 0x8

.field public static final SEPARATOR:Ljava/lang/String; = "/"

.field public static final TEXTURE_PACK_BIT:I = 0xe

.field public static TRACK_IMAGEINDEX:I = 0x0

.field public static TRACK_PIXELDATA:I = 0x0

.field public static final TRANSFORMATION_FLIP_HORIZONTAL:I = 0x1

.field public static final TRANSFORMATION_FLIP_VERTICAL:I = 0x2

.field public static final TRANSFORMATION_NONE:I = 0x0

.field private static final UNLINKED_RID_INDEX:I = 0x0

.field private static final UNLINKED_SCALE_INDEX:I = 0x1

.field public static final USE_ANIMATION_CACHING:Z = false

.field public static final USE_IMAGE_CACHING:Z = false

.field public static final USE_MIDP2_TRANSFORMATIONS:Z = true

.field public static final USE_NOKIAUI_TRANSFORMATIONS:Z = false

.field public static final USE_REALTIME_TRANSFORMATIONS:Z = true

.field private static final USE_REALTIME_TRANSFORMATIONS_FOR_ALPHA_IMAGES:Z = true

.field public static final USE_TEXTURES:Z = true

.field private static smAnimationCache:Ljava/util/Hashtable;

.field private static smBundleColorDepth:[B

.field private static smBundleStates:[I

.field private static smBundleType:[B

.field private static smBundleVersions:[I

.field private static smCrcTable:[I

.field public static smCurrentLoadingStep:I

.field private static smImageCache:Ljava/util/Hashtable;

.field private static smImageHandles:[I

.field private static smImageHandlesSize:I

.field private static smImageIDs:[I

.field private static smImageReferences:[S

.field private static smImageTransformation:[S

.field public static smImages:Ljava/util/Vector;

.field private static smPaletteIndices:[B

.field private static smPalettes:[[I

.field private static smSpriteObjectCache:Ljava/util/Vector;

.field private static smSpriteObjectID:[I

.field private static smSpriteObjectReference:[S

.field private static smTempSpriteObject:Ljava/lang/Object;

.field private static smTextureCoordinate:[[S

.field private static smTextureCounter:I

.field private static smTextureImage:[Lcom/dchoc/opengl/OGLTexture;

.field private static smTextureIndexes:[[I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const/4 v0, -0x1

    const/16 v1, 0xff0

    sput v0, Lcom/dchoc/spriteobject/DavinciUtilities;->TRACK_PIXELDATA:I

    sput v0, Lcom/dchoc/spriteobject/DavinciUtilities;->TRACK_IMAGEINDEX:I

    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0, v1, v1}, Ljava/util/Vector;-><init>(II)V

    sput-object v0, Lcom/dchoc/spriteobject/DavinciUtilities;->smImages:Ljava/util/Vector;

    new-array v0, v1, [S

    sput-object v0, Lcom/dchoc/spriteobject/DavinciUtilities;->smImageReferences:[S

    new-array v0, v1, [I

    sput-object v0, Lcom/dchoc/spriteobject/DavinciUtilities;->smImageIDs:[I

    new-array v0, v1, [B

    sput-object v0, Lcom/dchoc/spriteobject/DavinciUtilities;->smPaletteIndices:[B

    new-array v0, v1, [S

    sput-object v0, Lcom/dchoc/spriteobject/DavinciUtilities;->smImageTransformation:[S

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static addImageToLoadList(IIIII)V
    .locals 4

    const/4 v3, 0x0

    sget-object v0, Lcom/dchoc/spriteobject/DavinciUtilities;->smImageHandles:[I

    if-nez v0, :cond_0

    const/16 v0, 0x4fb0

    new-array v0, v0, [I

    sput-object v0, Lcom/dchoc/spriteobject/DavinciUtilities;->smImageHandles:[I

    :cond_0
    sget v0, Lcom/dchoc/spriteobject/DavinciUtilities;->smImageHandlesSize:I

    mul-int/lit8 v0, v0, 0x5

    sget-object v1, Lcom/dchoc/spriteobject/DavinciUtilities;->smImageHandles:[I

    array-length v1, v1

    if-ne v0, v1, :cond_1

    sget-object v1, Lcom/dchoc/spriteobject/DavinciUtilities;->smImageHandles:[I

    array-length v1, v1

    shl-int/lit8 v1, v1, 0x1

    new-array v1, v1, [I

    sget-object v2, Lcom/dchoc/spriteobject/DavinciUtilities;->smImageHandles:[I

    invoke-static {v2, v3, v1, v3, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    sput-object v1, Lcom/dchoc/spriteobject/DavinciUtilities;->smImageHandles:[I

    :cond_1
    sget-object v1, Lcom/dchoc/spriteobject/DavinciUtilities;->smImageHandles:[I

    aput p0, v1, v0

    sget-object v1, Lcom/dchoc/spriteobject/DavinciUtilities;->smImageHandles:[I

    add-int/lit8 v2, v0, 0x1

    aput p1, v1, v2

    sget-object v1, Lcom/dchoc/spriteobject/DavinciUtilities;->smImageHandles:[I

    add-int/lit8 v2, v0, 0x2

    aput p2, v1, v2

    sget-object v1, Lcom/dchoc/spriteobject/DavinciUtilities;->smImageHandles:[I

    add-int/lit8 v2, v0, 0x3

    aput p3, v1, v2

    sget-object v1, Lcom/dchoc/spriteobject/DavinciUtilities;->smImageHandles:[I

    add-int/lit8 v2, v0, 0x4

    aput p4, v1, v2

    sget v1, Lcom/dchoc/spriteobject/DavinciUtilities;->smImageHandlesSize:I

    add-int/lit8 v1, v1, 0x1

    sput v1, Lcom/dchoc/spriteobject/DavinciUtilities;->smImageHandlesSize:I

    :goto_0
    if-lez v0, :cond_2

    sget-object v1, Lcom/dchoc/spriteobject/DavinciUtilities;->smImageHandles:[I

    add-int/lit8 v2, v0, 0x1

    aget v1, v1, v2

    sget-object v2, Lcom/dchoc/spriteobject/DavinciUtilities;->smImageHandles:[I

    add-int/lit8 v3, v0, 0x1

    add-int/lit8 v3, v3, -0x5

    aget v2, v2, v3

    if-ge v1, v2, :cond_2

    sget-object v1, Lcom/dchoc/spriteobject/DavinciUtilities;->smImageHandles:[I

    add-int/lit8 v2, v0, -0x5

    const/4 v3, 0x5

    invoke-static {v1, v0, v2, v3}, Lcom/dchoc/spriteobject/DavinciUtilities;->swap([IIII)V

    add-int/lit8 v0, v0, -0x5

    goto :goto_0

    :cond_2
    return-void
.end method

.method private static adler32([BIII)I
    .locals 5

    const v4, 0xfff1

    ushr-int/lit8 v1, p3, 0x10

    const v0, 0xffff

    and-int/2addr v0, p3

    add-int v2, p2, p1

    :goto_0
    if-ge p1, v2, :cond_0

    aget-byte v3, p0, p1

    and-int/lit16 v3, v3, 0xff

    add-int/2addr v0, v3

    rem-int/2addr v0, v4

    add-int/2addr v1, v0

    rem-int/2addr v1, v4

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_0
    shl-int/lit8 v1, v1, 0x10

    add-int/2addr v0, v1

    return v0
.end method

.method private static animRefChange(II)V
    .locals 2

    sget-object v0, Lcom/dchoc/spriteobject/DavinciUtilities;->smSpriteObjectReference:[S

    aget-short v1, v0, p0

    add-int/2addr v1, p1

    int-to-short v1, v1

    aput-short v1, v0, p0

    sget-object v0, Lcom/dchoc/spriteobject/DavinciUtilities;->smSpriteObjectReference:[S

    aget-short v0, v0, p0

    if-gtz v0, :cond_0

    sget-object v0, Lcom/dchoc/spriteobject/DavinciUtilities;->smSpriteObjectReference:[S

    const/4 v1, 0x0

    aput-short v1, v0, p0

    invoke-static {p0}, Lcom/dchoc/spriteobject/DavinciUtilities;->getSpriteObjectFromCache(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/SpriteObject;->freeResources()V

    sget-object v0, Lcom/dchoc/spriteobject/DavinciUtilities;->smSpriteObjectCache:Ljava/util/Vector;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p0}, Ljava/util/Vector;->setElementAt(Ljava/lang/Object;I)V

    :cond_0
    return-void
.end method

.method public static final bilinearFilter([IIIII)I
    .locals 11

    shr-int/lit8 v4, p1, 0x8

    shr-int/lit8 v5, p2, 0x8

    mul-int v0, v5, p3

    add-int v6, v0, v4

    const/4 v0, -0x1

    if-eq v4, v0, :cond_2

    const/4 v0, -0x1

    if-eq v5, v0, :cond_2

    aget v3, p0, v6

    add-int/lit8 v0, p3, -0x1

    if-ge v4, v0, :cond_1

    add-int/lit8 v0, v6, 0x1

    aget v2, p0, v0

    :goto_0
    const v0, 0xffffff

    and-int/2addr v0, v2

    const v1, 0xffffff

    and-int/2addr v1, v3

    add-int/lit8 v7, p4, -0x1

    if-ge v5, v7, :cond_7

    add-int v1, v6, p3

    add-int/lit8 v5, p3, -0x1

    if-ge v4, v5, :cond_0

    add-int/lit8 v0, v1, 0x1

    aget v0, p0, v0

    :cond_0
    aget v1, p0, v1

    move v10, v1

    move v1, v0

    move v0, v10

    :goto_1
    and-int/lit16 v4, p2, 0xff

    and-int/lit16 v5, p1, 0xff

    ushr-int/lit8 v6, v3, 0x18

    ushr-int/lit8 v7, v0, 0x18

    sub-int/2addr v7, v6

    mul-int/2addr v7, v4

    shr-int/lit8 v7, v7, 0x8

    add-int/2addr v6, v7

    ushr-int/lit8 v7, v2, 0x18

    ushr-int/lit8 v8, v1, 0x18

    sub-int/2addr v8, v7

    mul-int/2addr v8, v4

    shr-int/lit8 v8, v8, 0x8

    add-int/2addr v7, v8

    sub-int/2addr v7, v6

    mul-int/2addr v7, v5

    shr-int/lit8 v7, v7, 0x8

    add-int/2addr v6, v7

    shl-int/lit8 v6, v6, 0x18

    const v7, 0xff00ff

    and-int/2addr v7, v3

    const v8, 0xff00ff

    and-int/2addr v8, v0

    sub-int/2addr v8, v7

    mul-int/2addr v8, v4

    shr-int/lit8 v8, v8, 0x8

    add-int/2addr v7, v8

    const v8, 0xff00ff

    and-int/2addr v7, v8

    const v8, 0xff00ff

    and-int/2addr v8, v2

    const v9, 0xff00ff

    and-int/2addr v9, v1

    sub-int/2addr v9, v8

    mul-int/2addr v9, v4

    shr-int/lit8 v9, v9, 0x8

    add-int/2addr v8, v9

    const v9, 0xff00ff

    and-int/2addr v8, v9

    sub-int/2addr v8, v7

    mul-int/2addr v8, v5

    shr-int/lit8 v8, v8, 0x8

    add-int/2addr v7, v8

    const v8, 0xff00ff

    and-int/2addr v7, v8

    or-int/2addr v6, v7

    const v7, 0xff00

    and-int/2addr v3, v7

    const v7, 0xff00

    and-int/2addr v0, v7

    sub-int/2addr v0, v3

    mul-int/2addr v0, v4

    shr-int/lit8 v0, v0, 0x8

    add-int/2addr v0, v3

    const v3, 0xff00

    and-int/2addr v2, v3

    const v3, 0xff00

    and-int/2addr v1, v3

    sub-int/2addr v1, v2

    mul-int/2addr v1, v4

    shr-int/lit8 v1, v1, 0x8

    add-int/2addr v1, v2

    sub-int/2addr v1, v0

    mul-int/2addr v1, v5

    shr-int/lit8 v1, v1, 0x8

    add-int/2addr v0, v1

    const v1, 0xff00

    and-int/2addr v0, v1

    or-int/2addr v0, v6

    return v0

    :cond_1
    const v0, 0xffffff

    and-int v2, v3, v0

    goto/16 :goto_0

    :cond_2
    const/4 v0, -0x1

    if-ne v4, v0, :cond_4

    add-int/lit8 v0, v6, 0x1

    const/4 v1, -0x1

    if-ne v5, v1, :cond_3

    add-int/2addr v0, p3

    aget v1, p0, v0

    const v0, 0xffffff

    and-int/2addr v0, v1

    move v2, v0

    move v3, v0

    goto/16 :goto_1

    :cond_3
    aget v3, p0, v0

    const v1, 0xffffff

    and-int/2addr v1, v3

    add-int/lit8 v2, p4, -0x1

    if-ge v5, v2, :cond_6

    add-int/2addr v0, p3

    aget v0, p0, v0

    :goto_2
    const v2, 0xffffff

    and-int/2addr v2, v0

    move v10, v2

    move v2, v3

    move v3, v1

    move v1, v0

    move v0, v10

    goto/16 :goto_1

    :cond_4
    add-int v0, v6, p3

    aget v2, p0, v0

    const v1, 0xffffff

    and-int/2addr v1, v2

    add-int/lit8 v3, p3, -0x1

    if-ge v4, v3, :cond_5

    add-int/lit8 v0, v0, 0x1

    aget v0, p0, v0

    :goto_3
    const v3, 0xffffff

    and-int/2addr v3, v0

    move v10, v2

    move v2, v3

    move v3, v1

    move v1, v0

    move v0, v10

    goto/16 :goto_1

    :cond_5
    move v0, v1

    goto :goto_3

    :cond_6
    move v0, v1

    goto :goto_2

    :cond_7
    move v10, v1

    move v1, v0

    move v0, v10

    goto/16 :goto_1
.end method

.method private static clearImageLoadingList()V
    .locals 2

    const/4 v1, 0x0

    const/4 v0, 0x0

    sput-object v0, Lcom/dchoc/spriteobject/DavinciUtilities;->smImageHandles:[I

    sput v1, Lcom/dchoc/spriteobject/DavinciUtilities;->smCurrentLoadingStep:I

    sput v1, Lcom/dchoc/spriteobject/DavinciUtilities;->smImageHandlesSize:I

    return-void
.end method

.method private static crc32([BII)I
    .locals 6

    const/16 v5, 0x100

    const/4 v2, 0x0

    sget-object v0, Lcom/dchoc/spriteobject/DavinciUtilities;->smCrcTable:[I

    if-nez v0, :cond_2

    new-array v0, v5, [I

    sput-object v0, Lcom/dchoc/spriteobject/DavinciUtilities;->smCrcTable:[I

    move v3, v2

    :goto_0
    if-ge v3, v5, :cond_2

    move v1, v2

    move v0, v3

    :goto_1
    const/16 v4, 0x8

    if-ge v1, v4, :cond_1

    and-int/lit8 v4, v0, 0x1

    if-eqz v4, :cond_0

    const v4, -0x12477ce0

    ushr-int/lit8 v0, v0, 0x1

    xor-int/2addr v0, v4

    :goto_2
    sget-object v4, Lcom/dchoc/spriteobject/DavinciUtilities;->smCrcTable:[I

    aput v0, v4, v3

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_0
    ushr-int/lit8 v0, v0, 0x1

    goto :goto_2

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    const/4 v0, -0x1

    add-int v1, p2, p1

    :goto_3
    if-ge p1, v1, :cond_3

    sget-object v2, Lcom/dchoc/spriteobject/DavinciUtilities;->smCrcTable:[I

    aget-byte v3, p0, p1

    xor-int/2addr v3, v0

    and-int/lit16 v3, v3, 0xff

    aget v2, v2, v3

    ushr-int/lit8 v0, v0, 0x8

    xor-int/2addr v0, v2

    add-int/lit8 p1, p1, 0x1

    goto :goto_3

    :cond_3
    xor-int/lit8 v0, v0, -0x1

    return v0
.end method

.method public static createPng([I[BIIIIII)[B
    .locals 26

    and-int/lit8 v2, p6, 0x1

    if-eqz v2, :cond_0

    const/4 v2, 0x1

    move/from16 v17, v2

    :goto_0
    and-int/lit8 v2, p6, 0x2

    if-eqz v2, :cond_1

    const/4 v2, 0x1

    move/from16 v16, v2

    :goto_1
    const/4 v2, -0x1

    move/from16 v0, p4

    if-ne v0, v2, :cond_2

    if-eqz p5, :cond_2

    const/4 v2, 0x1

    move v8, v2

    :goto_2
    const/4 v4, 0x4

    const/4 v3, 0x4

    const/4 v2, 0x0

    const/4 v5, -0x1

    move/from16 v0, p4

    if-ne v0, v5, :cond_3

    const/4 v4, 0x1

    const/4 v3, 0x1

    move-object/from16 v0, p0

    array-length v2, v0

    mul-int/lit8 v2, v2, 0x3

    add-int/lit8 v2, v2, 0x4

    add-int/lit8 v2, v2, 0x4

    add-int/lit8 v2, v2, 0x4

    add-int/lit8 v2, v2, 0x1

    add-int/lit8 v2, v2, 0x4

    add-int/lit8 v2, v2, 0x4

    add-int/lit8 v2, v2, 0x4

    move v15, v3

    move v5, v4

    move v3, v2

    :goto_3
    mul-int v2, p2, p7

    shr-int/lit8 v9, v2, 0xa

    if-lez v9, :cond_4

    :goto_4
    mul-int v2, p3, p7

    shr-int/lit8 v2, v2, 0xa

    if-lez v2, :cond_5

    :goto_5
    const v4, 0xfffb

    mul-int v6, v9, v5

    add-int/lit8 v6, v6, 0x1

    rem-int v6, v4, v6

    sub-int v14, v4, v6

    mul-int v4, v9, v2

    mul-int/2addr v4, v5

    add-int v18, v4, v2

    add-int/lit8 v4, v18, -0x1

    div-int/2addr v4, v14

    add-int/lit8 v19, v4, 0x1

    add-int/lit8 v4, v18, 0x6

    mul-int/lit8 v6, v19, 0x5

    add-int/2addr v6, v4

    add-int/lit8 v4, v6, 0x39

    add-int/2addr v3, v4

    new-array v0, v3, [B

    move-object/from16 v20, v0

    const/4 v3, 0x0

    const/16 v4, -0x77

    aput-byte v4, v20, v3

    const/4 v3, 0x1

    const/16 v4, 0x50

    aput-byte v4, v20, v3

    const/4 v3, 0x2

    const/16 v4, 0x4e

    aput-byte v4, v20, v3

    const/4 v3, 0x3

    const/16 v4, 0x47

    aput-byte v4, v20, v3

    const/4 v3, 0x4

    const/16 v4, 0xd

    aput-byte v4, v20, v3

    const/4 v3, 0x5

    const/16 v4, 0xa

    aput-byte v4, v20, v3

    const/4 v3, 0x6

    const/16 v4, 0x1a

    aput-byte v4, v20, v3

    const/4 v3, 0x7

    const/16 v4, 0xa

    aput-byte v4, v20, v3

    const/16 v3, 0xb

    const/16 v4, 0xd

    aput-byte v4, v20, v3

    const/16 v3, 0xc

    const/16 v4, 0x49

    aput-byte v4, v20, v3

    const/16 v3, 0xd

    const/16 v4, 0x48

    aput-byte v4, v20, v3

    const/16 v3, 0xe

    const/16 v4, 0x44

    aput-byte v4, v20, v3

    const/16 v3, 0xf

    const/16 v4, 0x52

    aput-byte v4, v20, v3

    const/16 v3, 0x12

    shr-int/lit8 v4, v9, 0x8

    int-to-byte v4, v4

    aput-byte v4, v20, v3

    const/16 v3, 0x13

    int-to-byte v4, v9

    aput-byte v4, v20, v3

    const/16 v3, 0x16

    shr-int/lit8 v4, v2, 0x8

    int-to-byte v4, v4

    aput-byte v4, v20, v3

    const/16 v3, 0x17

    int-to-byte v4, v2

    aput-byte v4, v20, v3

    const/16 v3, 0x18

    const/16 v4, 0x8

    aput-byte v4, v20, v3

    const/16 v4, 0x19

    const/4 v3, -0x1

    move/from16 v0, p4

    if-ne v0, v3, :cond_6

    const/4 v3, 0x3

    :goto_6
    int-to-byte v3, v3

    aput-byte v3, v20, v4

    const/16 v3, 0xc

    const/16 v4, 0x11

    move-object/from16 v0, v20

    invoke-static {v0, v3, v4}, Lcom/dchoc/spriteobject/DavinciUtilities;->crc32([BII)I

    move-result v3

    const/16 v4, 0x1d

    shr-int/lit8 v7, v3, 0x18

    int-to-byte v7, v7

    aput-byte v7, v20, v4

    const/16 v4, 0x1e

    shr-int/lit8 v7, v3, 0x10

    int-to-byte v7, v7

    aput-byte v7, v20, v4

    const/16 v4, 0x1f

    shr-int/lit8 v7, v3, 0x8

    int-to-byte v7, v7

    aput-byte v7, v20, v4

    const/16 v4, 0x20

    int-to-byte v3, v3

    aput-byte v3, v20, v4

    const/16 v3, 0x21

    const/4 v4, -0x1

    move/from16 v0, p4

    if-ne v0, v4, :cond_8

    move-object/from16 v0, p0

    array-length v3, v0

    mul-int/lit8 v7, v3, 0x3

    const/16 v3, 0x23

    shr-int/lit8 v4, v7, 0x8

    int-to-byte v4, v4

    aput-byte v4, v20, v3

    const/16 v3, 0x24

    int-to-byte v4, v7

    aput-byte v4, v20, v3

    const/16 v3, 0x25

    const/16 v4, 0x50

    aput-byte v4, v20, v3

    const/16 v3, 0x26

    const/16 v4, 0x4c

    aput-byte v4, v20, v3

    const/16 v3, 0x27

    const/16 v4, 0x54

    aput-byte v4, v20, v3

    const/16 v3, 0x28

    const/16 v4, 0x45

    aput-byte v4, v20, v3

    const/16 v4, 0x29

    const/4 v3, 0x0

    :goto_7
    move-object/from16 v0, p0

    array-length v10, v0

    if-ge v3, v10, :cond_7

    add-int/lit8 v10, v4, 0x1

    aget v11, p0, v3

    shr-int/lit8 v11, v11, 0x10

    int-to-byte v11, v11

    aput-byte v11, v20, v4

    add-int/lit8 v11, v10, 0x1

    aget v4, p0, v3

    shr-int/lit8 v4, v4, 0x8

    int-to-byte v4, v4

    aput-byte v4, v20, v10

    add-int/lit8 v4, v11, 0x1

    aget v10, p0, v3

    int-to-byte v10, v10

    aput-byte v10, v20, v11

    add-int/lit8 v3, v3, 0x1

    goto :goto_7

    :cond_0
    const/4 v2, 0x0

    move/from16 v17, v2

    goto/16 :goto_0

    :cond_1
    const/4 v2, 0x0

    move/from16 v16, v2

    goto/16 :goto_1

    :cond_2
    const/4 v2, 0x0

    move v8, v2

    goto/16 :goto_2

    :cond_3
    const/16 v5, 0xfe

    move/from16 v0, p4

    if-ne v0, v5, :cond_19

    const/4 v3, 0x3

    move v15, v3

    move v5, v4

    move v3, v2

    goto/16 :goto_3

    :cond_4
    const/4 v9, 0x1

    goto/16 :goto_4

    :cond_5
    const/4 v2, 0x1

    goto/16 :goto_5

    :cond_6
    const/4 v3, 0x6

    goto/16 :goto_6

    :cond_7
    sub-int v3, v4, v7

    add-int/lit8 v3, v3, -0x4

    add-int/lit8 v7, v7, 0x4

    move-object/from16 v0, v20

    invoke-static {v0, v3, v7}, Lcom/dchoc/spriteobject/DavinciUtilities;->crc32([BII)I

    move-result v3

    add-int/lit8 v7, v4, 0x1

    ushr-int/lit8 v10, v3, 0x18

    int-to-byte v10, v10

    aput-byte v10, v20, v4

    add-int/lit8 v4, v7, 0x1

    ushr-int/lit8 v10, v3, 0x10

    int-to-byte v10, v10

    aput-byte v10, v20, v7

    add-int/lit8 v7, v4, 0x1

    ushr-int/lit8 v10, v3, 0x8

    int-to-byte v10, v10

    aput-byte v10, v20, v4

    add-int/lit8 v4, v7, 0x1

    int-to-byte v3, v3

    aput-byte v3, v20, v7

    add-int/lit8 v3, v4, 0x3

    add-int/lit8 v4, v3, 0x1

    const/4 v7, 0x1

    aput-byte v7, v20, v3

    add-int/lit8 v3, v4, 0x1

    const/16 v7, 0x74

    aput-byte v7, v20, v4

    add-int/lit8 v4, v3, 0x1

    const/16 v7, 0x52

    aput-byte v7, v20, v3

    add-int/lit8 v3, v4, 0x1

    const/16 v7, 0x4e

    aput-byte v7, v20, v4

    add-int/lit8 v4, v3, 0x1

    const/16 v7, 0x53

    aput-byte v7, v20, v3

    add-int/lit8 v3, v4, 0x1

    add-int/lit8 v4, v3, -0x5

    const/4 v7, 0x5

    move-object/from16 v0, v20

    invoke-static {v0, v4, v7}, Lcom/dchoc/spriteobject/DavinciUtilities;->crc32([BII)I

    move-result v4

    add-int/lit8 v7, v3, 0x1

    ushr-int/lit8 v10, v4, 0x18

    int-to-byte v10, v10

    aput-byte v10, v20, v3

    add-int/lit8 v3, v7, 0x1

    ushr-int/lit8 v10, v4, 0x10

    int-to-byte v10, v10

    aput-byte v10, v20, v7

    add-int/lit8 v7, v3, 0x1

    ushr-int/lit8 v10, v4, 0x8

    int-to-byte v10, v10

    aput-byte v10, v20, v3

    add-int/lit8 v3, v7, 0x1

    int-to-byte v4, v4

    aput-byte v4, v20, v7

    :cond_8
    add-int/lit8 v4, v3, 0x1

    shr-int/lit8 v7, v6, 0x18

    int-to-byte v7, v7

    aput-byte v7, v20, v3

    add-int/lit8 v3, v4, 0x1

    shr-int/lit8 v7, v6, 0x10

    int-to-byte v7, v7

    aput-byte v7, v20, v4

    add-int/lit8 v4, v3, 0x1

    shr-int/lit8 v7, v6, 0x8

    int-to-byte v7, v7

    aput-byte v7, v20, v3

    add-int/lit8 v21, v4, 0x1

    int-to-byte v3, v6

    aput-byte v3, v20, v4

    add-int/lit8 v3, v21, 0x1

    const/16 v4, 0x49

    aput-byte v4, v20, v21

    add-int/lit8 v4, v3, 0x1

    const/16 v6, 0x44

    aput-byte v6, v20, v3

    add-int/lit8 v3, v4, 0x1

    const/16 v6, 0x41

    aput-byte v6, v20, v4

    add-int/lit8 v4, v3, 0x1

    const/16 v6, 0x54

    aput-byte v6, v20, v3

    add-int/lit8 v3, v4, 0x1

    const/16 v6, 0x78

    aput-byte v6, v20, v4

    add-int/lit8 v6, v3, 0x1

    const/4 v4, 0x1

    aput-byte v4, v20, v3

    const/4 v7, 0x1

    const/4 v12, 0x0

    const/16 v3, 0x400

    move/from16 v0, p7

    if-ne v0, v3, :cond_b

    if-nez p6, :cond_b

    if-eqz v8, :cond_b

    const/4 v3, 0x1

    :goto_8
    mul-int v22, v5, v9

    const/4 v4, 0x0

    move v13, v4

    move v4, v14

    :goto_9
    move/from16 v0, v19

    if-ge v13, v0, :cond_16

    add-int/lit8 v5, v19, -0x1

    if-ne v13, v5, :cond_9

    const/4 v4, 0x1

    aput-byte v4, v20, v6

    add-int/lit8 v4, v18, -0x1

    rem-int/2addr v4, v14

    add-int/lit8 v4, v4, 0x1

    :cond_9
    add-int/lit8 v5, v6, 0x1

    add-int/lit8 v6, v5, 0x1

    int-to-byte v8, v4

    aput-byte v8, v20, v5

    add-int/lit8 v5, v6, 0x1

    shr-int/lit8 v8, v4, 0x8

    int-to-byte v8, v8

    aput-byte v8, v20, v6

    const v6, 0xffff

    xor-int v8, v4, v6

    add-int/lit8 v10, v5, 0x1

    int-to-byte v6, v8

    aput-byte v6, v20, v5

    add-int/lit8 v6, v10, 0x1

    shr-int/lit8 v5, v8, 0x8

    int-to-byte v5, v5

    aput-byte v5, v20, v10

    const/4 v5, 0x0

    :goto_a
    if-ge v12, v2, :cond_15

    if-ge v5, v4, :cond_15

    add-int/lit8 v23, v5, 0x1

    add-int/lit8 v6, v6, 0x1

    if-eqz v16, :cond_c

    sub-int v5, v2, v12

    add-int/lit8 v5, v5, -0x1

    :goto_b
    const/16 v8, 0x400

    move/from16 v0, p7

    if-eq v0, v8, :cond_a

    shl-int/lit8 v5, v5, 0xa

    div-int v5, v5, p7

    :cond_a
    mul-int v8, p2, v15

    mul-int/2addr v5, v8

    add-int v10, v5, p5

    const/4 v5, -0x1

    move/from16 v0, p4

    if-ne v0, v5, :cond_e

    const/16 v5, 0x400

    move/from16 v0, p7

    if-ne v0, v5, :cond_e

    if-eqz v17, :cond_d

    add-int v5, v10, v9

    add-int/lit8 v5, v5, -0x1

    move v8, v5

    move v5, v6

    move v6, v9

    :goto_c
    add-int/lit8 v6, v6, -0x1

    if-ltz v6, :cond_14

    add-int/lit8 v11, v5, 0x1

    add-int/lit8 v10, v8, -0x1

    aget-byte v8, p1, v8

    aput-byte v8, v20, v5

    move v8, v10

    move v5, v11

    goto :goto_c

    :cond_b
    const/4 v3, 0x0

    goto :goto_8

    :cond_c
    move v5, v12

    goto :goto_b

    :cond_d
    move v8, v10

    move v5, v6

    move v6, v9

    :goto_d
    add-int/lit8 v6, v6, -0x1

    if-ltz v6, :cond_14

    add-int/lit8 v11, v5, 0x1

    add-int/lit8 v10, v8, 0x1

    aget-byte v8, p1, v8

    aput-byte v8, v20, v5

    move v8, v10

    move v5, v11

    goto :goto_d

    :cond_e
    const/4 v8, 0x0

    :goto_e
    if-ge v8, v9, :cond_13

    if-eqz v17, :cond_11

    sub-int v5, v9, v8

    add-int/lit8 v5, v5, -0x1

    :goto_f
    const/16 v11, 0x400

    move/from16 v0, p7

    if-eq v0, v11, :cond_f

    shl-int/lit8 v5, v5, 0xa

    div-int v5, v5, p7

    :cond_f
    mul-int/2addr v5, v15

    add-int v11, v10, v5

    add-int/lit8 v5, v6, 0x1

    aget-byte v24, p1, v11

    aput-byte v24, v20, v6

    const/4 v6, -0x1

    move/from16 v0, p4

    if-eq v0, v6, :cond_10

    add-int/lit8 v6, v5, 0x1

    add-int/lit8 v11, v11, 0x1

    aget-byte v24, p1, v11

    aput-byte v24, v20, v5

    add-int/lit8 v24, v6, 0x1

    add-int/lit8 v5, v11, 0x1

    aget-byte v11, p1, v5

    aput-byte v11, v20, v6

    add-int/lit8 v6, v24, 0x1

    const/16 v11, 0xff

    move/from16 v0, p4

    if-ne v0, v11, :cond_12

    add-int/lit8 v5, v5, 0x1

    aget-byte v5, p1, v5

    :goto_10
    aput-byte v5, v20, v24

    move v5, v6

    :cond_10
    add-int/lit8 v8, v8, 0x1

    move v6, v5

    goto :goto_e

    :cond_11
    move v5, v8

    goto :goto_f

    :cond_12
    const/4 v5, -0x1

    goto :goto_10

    :cond_13
    move v5, v6

    :cond_14
    add-int v6, v23, v22

    add-int/lit8 v12, v12, 0x1

    move/from16 v25, v6

    move v6, v5

    move/from16 v5, v25

    goto/16 :goto_a

    :cond_15
    if-nez v3, :cond_18

    sub-int v5, v6, v4

    move-object/from16 v0, v20

    invoke-static {v0, v5, v4, v7}, Lcom/dchoc/spriteobject/DavinciUtilities;->adler32([BIII)I

    move-result v5

    :goto_11
    add-int/lit8 v7, v13, 0x1

    move v13, v7

    move v7, v5

    goto/16 :goto_9

    :cond_16
    if-eqz v3, :cond_17

    add-int/lit8 v2, v6, 0x1

    const/4 v3, 0x2

    aget-byte v3, p1, v3

    aput-byte v3, v20, v6

    add-int/lit8 v3, v2, 0x1

    const/4 v4, 0x3

    aget-byte v4, p1, v4

    aput-byte v4, v20, v2

    add-int/lit8 v2, v3, 0x1

    const/4 v4, 0x4

    aget-byte v4, p1, v4

    aput-byte v4, v20, v3

    add-int/lit8 v3, v2, 0x1

    const/4 v4, 0x5

    aget-byte v4, p1, v4

    aput-byte v4, v20, v2

    add-int/lit8 v2, v3, 0x1

    const/4 v4, 0x6

    aget-byte v4, p1, v4

    aput-byte v4, v20, v3

    add-int/lit8 v3, v2, 0x1

    const/4 v4, 0x7

    aget-byte v4, p1, v4

    aput-byte v4, v20, v2

    add-int/lit8 v2, v3, 0x1

    const/16 v4, 0x8

    aget-byte v4, p1, v4

    aput-byte v4, v20, v3

    const/16 v3, 0x9

    aget-byte v3, p1, v3

    aput-byte v3, v20, v2

    :goto_12
    add-int/lit8 v2, v2, 0x5

    add-int/lit8 v3, v2, 0x1

    const/16 v4, 0x49

    aput-byte v4, v20, v2

    add-int/lit8 v2, v3, 0x1

    const/16 v4, 0x45

    aput-byte v4, v20, v3

    add-int/lit8 v3, v2, 0x1

    const/16 v4, 0x4e

    aput-byte v4, v20, v2

    add-int/lit8 v2, v3, 0x1

    const/16 v4, 0x44

    aput-byte v4, v20, v3

    add-int/lit8 v3, v2, 0x1

    const/16 v4, -0x52

    aput-byte v4, v20, v2

    add-int/lit8 v2, v3, 0x1

    const/16 v4, 0x42

    aput-byte v4, v20, v3

    add-int/lit8 v3, v2, 0x1

    const/16 v4, 0x60

    aput-byte v4, v20, v2

    const/16 v2, -0x7e

    aput-byte v2, v20, v3

    return-object v20

    :cond_17
    add-int/lit8 v2, v6, 0x1

    ushr-int/lit8 v3, v7, 0x18

    int-to-byte v3, v3

    aput-byte v3, v20, v6

    add-int/lit8 v3, v2, 0x1

    ushr-int/lit8 v4, v7, 0x10

    int-to-byte v4, v4

    aput-byte v4, v20, v2

    add-int/lit8 v2, v3, 0x1

    ushr-int/lit8 v4, v7, 0x8

    int-to-byte v4, v4

    aput-byte v4, v20, v3

    add-int/lit8 v3, v2, 0x1

    int-to-byte v4, v7

    aput-byte v4, v20, v2

    sub-int v2, v3, v21

    move-object/from16 v0, v20

    move/from16 v1, v21

    invoke-static {v0, v1, v2}, Lcom/dchoc/spriteobject/DavinciUtilities;->crc32([BII)I

    move-result v4

    add-int/lit8 v2, v3, 0x1

    ushr-int/lit8 v5, v4, 0x18

    int-to-byte v5, v5

    aput-byte v5, v20, v3

    add-int/lit8 v3, v2, 0x1

    ushr-int/lit8 v5, v4, 0x10

    int-to-byte v5, v5

    aput-byte v5, v20, v2

    add-int/lit8 v2, v3, 0x1

    ushr-int/lit8 v5, v4, 0x8

    int-to-byte v5, v5

    aput-byte v5, v20, v3

    int-to-byte v3, v4

    aput-byte v3, v20, v2

    goto :goto_12

    :cond_18
    move v5, v7

    goto/16 :goto_11

    :cond_19
    move v15, v3

    move v5, v4

    move v3, v2

    goto/16 :goto_3
.end method

.method public static fillEllipse(Ljavax/microedition/lcdui/Graphics;IIII)V
    .locals 1

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getRenderingPlatform()Lcom/dchoc/toolkit/IRenderingPlatform;

    move-result-object v0

    invoke-interface {v0, p0}, Lcom/dchoc/toolkit/IRenderingPlatform;->setGraphicsContext(Ljavax/microedition/lcdui/Graphics;)V

    invoke-interface {v0, p1, p2, p3, p4}, Lcom/dchoc/toolkit/IRenderingPlatform;->fillEllipse(IIII)V

    return-void
.end method

.method private static findIndex(III)I
    .locals 3

    const/4 v1, -0x1

    sget-object v0, Lcom/dchoc/spriteobject/DavinciUtilities;->smImages:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    :cond_0
    add-int/lit8 v0, v0, -0x1

    if-ltz v0, :cond_2

    sget-object v2, Lcom/dchoc/spriteobject/DavinciUtilities;->smImageIDs:[I

    aget v2, v2, v0

    if-ne v2, p0, :cond_0

    if-eq p0, v1, :cond_1

    sget-object v2, Lcom/dchoc/spriteobject/DavinciUtilities;->smPaletteIndices:[B

    aget-byte v2, v2, v0

    and-int/lit16 v2, v2, 0xff

    if-ne p1, v2, :cond_0

    sget-object v2, Lcom/dchoc/spriteobject/DavinciUtilities;->smImageTransformation:[S

    aget-short v2, v2, v0

    if-ne p2, v2, :cond_0

    :cond_1
    :goto_0
    return v0

    :cond_2
    move v0, v1

    goto :goto_0
.end method

.method public static freeCRCTable()V
    .locals 1

    const/4 v0, 0x0

    sput-object v0, Lcom/dchoc/spriteobject/DavinciUtilities;->smCrcTable:[I

    return-void
.end method

.method public static freeImageResources()V
    .locals 2

    const/16 v1, 0xff0

    sget-object v0, Lcom/dchoc/spriteobject/DavinciUtilities;->smImages:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->removeAllElements()V

    new-array v0, v1, [I

    sput-object v0, Lcom/dchoc/spriteobject/DavinciUtilities;->smImageIDs:[I

    new-array v0, v1, [B

    sput-object v0, Lcom/dchoc/spriteobject/DavinciUtilities;->smPaletteIndices:[B

    new-array v0, v1, [S

    sput-object v0, Lcom/dchoc/spriteobject/DavinciUtilities;->smImageTransformation:[S

    new-array v0, v1, [S

    sput-object v0, Lcom/dchoc/spriteobject/DavinciUtilities;->smImageReferences:[S

    invoke-static {}, Lcom/dchoc/spriteobject/DavinciUtilities;->clearImageLoadingList()V

    return-void
.end method

.method public static getAdditionalLoadingCount()I
    .locals 1

    sget v0, Lcom/dchoc/spriteobject/DavinciUtilities;->smImageHandlesSize:I

    return v0
.end method

.method public static getBundleState(I)I
    .locals 1

    :try_start_0
    sget-object v0, Lcom/dchoc/spriteobject/DavinciUtilities;->smBundleStates:[I

    aget v0, v0, p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    return v0

    :catch_0
    move-exception v0

    const/4 v0, -0x1

    goto :goto_0
.end method

.method public static getBundleVersion(I)I
    .locals 1

    sget-object v0, Lcom/dchoc/spriteobject/DavinciUtilities;->smBundleVersions:[I

    aget v0, v0, p0

    return v0
.end method

.method private static getImage(IIIII)Lcom/dchoc/opengl/OGLTexture;
    .locals 2

    const/16 v0, 0xfd

    if-ne p2, v0, :cond_1

    sget-object v0, Lcom/dchoc/spriteobject/DavinciUtilities;->smBundleType:[B

    aget-byte v0, v0, p0

    if-nez v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "bundle_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_0
    :try_start_0
    sget-object v1, Lcom/dchoc/spriteobject/DavinciUtilities;->smBundleColorDepth:[B

    aget-byte v1, v1, p0

    invoke-static {v0, v1}, Lcom/dchoc/opengl/OGLTextureManager;->loadTexture(Ljava/lang/String;I)Lcom/dchoc/opengl/OGLTexture;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v0

    :goto_1
    return-object v0

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/dchoc/spriteobject/ServerBundle;->SERVER_FILES_LOCALPATH_PREFIX:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "bundle_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "--"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Lcom/dchoc/spriteobject/DavinciUtilities;->smBundleVersions:[I

    aget v1, v1, p0

    invoke-static {v1}, Lcom/dchoc/spriteobject/DavinciUtilities;->getVersionText(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "--"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_1
    const/4 v0, 0x0

    goto :goto_1
.end method

.method public static getImageFromCache(I)Lcom/dchoc/opengl/OGLRegion;
    .locals 1

    sget-object v0, Lcom/dchoc/spriteobject/DavinciUtilities;->smImages:Ljava/util/Vector;

    invoke-virtual {v0, p0}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/opengl/OGLRegion;

    return-object v0
.end method

.method private static getImagePixels([I[BIIIIII)[I
    .locals 11

    mul-int v1, p2, p3

    new-array v4, v1, [I

    const/4 v1, 0x0

    move v3, p3

    move/from16 v2, p5

    :goto_0
    add-int/lit8 v7, v3, -0x1

    if-ltz v7, :cond_3

    const/4 v3, -0x1

    if-ne p4, v3, :cond_1

    move v5, v1

    move v1, p2

    :goto_1
    add-int/lit8 v1, v1, -0x1

    if-ltz v1, :cond_0

    add-int/lit8 v6, v5, 0x1

    add-int/lit8 v3, v2, 0x1

    aget-byte v2, p1, v2

    and-int/lit16 v2, v2, 0xff

    aget v2, p0, v2

    aput v2, v4, v5

    move v2, v3

    move v5, v6

    goto :goto_1

    :cond_0
    move v3, v7

    move v1, v5

    goto :goto_0

    :cond_1
    move v6, v1

    move v1, p2

    :goto_2
    add-int/lit8 v5, v1, -0x1

    if-ltz v5, :cond_2

    add-int/lit8 v1, v2, 0x1

    aget-byte v2, p1, v2

    and-int/lit16 v2, v2, 0xff

    shl-int/lit8 v8, v2, 0x10

    add-int/lit8 v2, v1, 0x1

    aget-byte v1, p1, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v9, v1, 0x8

    add-int/lit8 v3, v2, 0x1

    aget-byte v1, p1, v2

    and-int/lit16 v10, v1, 0xff

    const/high16 v1, -0x1000000

    const/16 v2, 0xff

    if-ne p4, v2, :cond_5

    add-int/lit8 v2, v3, 0x1

    aget-byte v1, p1, v3

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x18

    :goto_3
    add-int/lit8 v3, v6, 0x1

    or-int/2addr v1, v8

    or-int/2addr v1, v9

    or-int/2addr v1, v10

    aput v1, v4, v6

    move v1, v5

    move v6, v3

    goto :goto_2

    :cond_2
    move v3, v7

    move v1, v6

    goto :goto_0

    :cond_3
    const/16 v1, 0x400

    move/from16 v0, p7

    if-eq v0, v1, :cond_4

    move/from16 v0, p7

    invoke-static {v4, p2, p3, v0}, Lcom/dchoc/spriteobject/DavinciUtilities;->scalePixelBuffer([IIII)[I

    move-result-object v1

    move/from16 v0, p7

    invoke-static {p2, v0}, Lcom/dchoc/spriteobject/DavinciUtilities;->getScaledValue(II)I

    move-result p2

    move/from16 v0, p7

    invoke-static {p3, v0}, Lcom/dchoc/spriteobject/DavinciUtilities;->getScaledValue(II)I

    move-result p3

    :goto_4
    move/from16 v0, p6

    invoke-static {v1, p2, p3, v0}, Lcom/dchoc/spriteobject/DavinciUtilities;->transformBuffer([IIII)V

    return-object v1

    :cond_4
    move-object v1, v4

    goto :goto_4

    :cond_5
    move v2, v3

    goto :goto_3
.end method

.method public static getMovementX([BI)I
    .locals 2

    const/4 v0, -0x1

    if-eq p1, v0, :cond_0

    shl-int/lit8 v0, p1, 0x1

    aget-byte v1, p0, v0

    shl-int/lit8 v1, v1, 0x8

    add-int/lit8 v0, v0, 0x1

    aget-byte v0, p0, v0

    and-int/lit16 v0, v0, 0xff

    or-int/2addr v0, v1

    add-int/lit8 v1, v0, 0x1

    aget-byte v0, p0, v0

    if-nez v0, :cond_0

    add-int/lit8 v0, v1, 0x1

    aget-byte v1, p0, v1

    shl-int/lit8 v1, v1, 0x8

    aget-byte v0, p0, v0

    and-int/lit16 v0, v0, 0xff

    or-int/2addr v0, v1

    int-to-short v0, v0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public static getMovementY([BI)I
    .locals 2

    const/4 v0, -0x1

    if-eq p1, v0, :cond_0

    shl-int/lit8 v0, p1, 0x1

    aget-byte v1, p0, v0

    shl-int/lit8 v1, v1, 0x8

    add-int/lit8 v0, v0, 0x1

    aget-byte v0, p0, v0

    and-int/lit16 v0, v0, 0xff

    or-int/2addr v0, v1

    add-int/lit8 v1, v0, 0x1

    aget-byte v0, p0, v0

    if-nez v0, :cond_0

    add-int/lit8 v0, v1, 0x2

    add-int/lit8 v1, v0, 0x1

    aget-byte v0, p0, v0

    shl-int/lit8 v0, v0, 0x8

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    or-int/2addr v0, v1

    int-to-short v0, v0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public static final getRange(II)I
    .locals 2

    invoke-static {p1}, Ljava/lang/Math;->abs(I)I

    move-result v0

    invoke-static {p0}, Ljava/lang/Math;->abs(I)I

    move-result v1

    if-le v1, v0, :cond_0

    mul-int/lit8 v0, v0, 0x6a

    shr-int/lit8 v0, v0, 0x8

    add-int/2addr v0, v1

    :goto_0
    return v0

    :cond_0
    mul-int/lit8 v1, v1, 0x6a

    shr-int/lit8 v1, v1, 0x8

    add-int/2addr v0, v1

    goto :goto_0
.end method

.method private static getScaledValue(II)I
    .locals 1

    mul-int v0, p0, p1

    shr-int/lit8 v0, v0, 0xa

    if-lez v0, :cond_0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x1

    goto :goto_0
.end method

.method public static getSpriteObjectFromCache(I)Lcom/dchoc/spriteobject/SpriteObject;
    .locals 1

    sget-object v0, Lcom/dchoc/spriteobject/DavinciUtilities;->smSpriteObjectCache:Ljava/util/Vector;

    invoke-virtual {v0, p0}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/spriteobject/SpriteObject;

    return-object v0
.end method

.method public static getTexture(I)Lcom/dchoc/opengl/OGLRegion;
    .locals 4

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v0, 0x0

    const/4 v1, -0x1

    if-ne p0, v1, :cond_0

    :goto_0
    return-object v0

    :cond_0
    invoke-static {p0, v2, v3}, Lcom/dchoc/spriteobject/DavinciUtilities;->loadAnimation(IZI)Lcom/dchoc/spriteobject/Animation;

    move-result-object v1

    new-array v0, v2, [Lcom/dchoc/opengl/OGLRegion;

    invoke-virtual {v1, v3}, Lcom/dchoc/spriteobject/Animation;->getFrame(I)Lcom/dchoc/spriteobject/AnimationFrame;

    move-result-object v2

    invoke-virtual {v2, v0}, Lcom/dchoc/spriteobject/AnimationFrame;->getTextures([Lcom/dchoc/opengl/OGLRegion;)I

    aget-object v0, v0, v3

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/Animation;->freeResources()V

    goto :goto_0
.end method

.method private static getTextureFromCache(IIIII)Lcom/dchoc/opengl/OGLRegion;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method private static getUnlinkedRID(IIF)[I
    .locals 13

    const/4 v11, 0x2

    const/4 v5, -0x1

    const/4 v0, 0x0

    const/4 v10, 0x1

    new-array v4, v11, [I

    aput v5, v4, v0

    float-to-int v1, p2

    aput v1, v4, v10

    invoke-static {p0}, Lcom/dchoc/toolkit/Toolkit;->getResourceByteArray(I)Lcom/dchoc/toolkit/DChocByteArray;

    move-result-object v6

    if-eq p1, v10, :cond_0

    invoke-static {}, Lcom/dchoc/iphonewrappers/DeviceWrapper;->useHDGraphics()Z

    move-result v1

    if-nez v1, :cond_1

    if-eq p1, v11, :cond_1

    :cond_0
    aput v10, v4, v10

    :cond_1
    aput p0, v4, v0

    :try_start_0
    invoke-virtual {v6}, Lcom/dchoc/toolkit/DChocByteArray;->readByte()B

    move-result v1

    if-ne v1, v10, :cond_2

    invoke-virtual {v6}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v8

    move v7, v0

    move v2, v5

    move v3, v5

    move v0, v5

    :goto_0
    if-ge v7, v8, :cond_3

    invoke-virtual {v6}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v9

    invoke-virtual {v6}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v1

    packed-switch v9, :pswitch_data_0

    move v1, v2

    move v2, v3

    :goto_1
    add-int/lit8 v3, v7, 0x1

    move v7, v3

    move v3, v2

    move v2, v1

    goto :goto_0

    :cond_2
    move-object v0, v4

    :goto_2
    return-object v0

    :pswitch_0
    move v12, v2

    move v2, v1

    move v1, v12

    goto :goto_1

    :pswitch_1
    move v2, v3

    goto :goto_1

    :pswitch_2
    move v0, v1

    move v1, v2

    move v2, v3

    goto :goto_1

    :cond_3
    invoke-static {}, Lcom/dchoc/iphonewrappers/DeviceWrapper;->isVGA()Z

    move-result v1

    if-eqz v1, :cond_5

    if-ne v2, v5, :cond_4

    const/4 v0, 0x0

    aput v3, v4, v0

    const/4 v0, 0x1

    const/4 v1, 0x1

    aput v1, v4, v0

    move-object v0, v4

    goto :goto_2

    :cond_4
    const/4 v0, 0x0

    aput v2, v4, v0

    invoke-static {v2}, Lcom/dchoc/toolkit/Toolkit;->getResourceByteArray(I)Lcom/dchoc/toolkit/DChocByteArray;

    move-result-object v0

    :goto_3
    invoke-virtual {v0}, Lcom/dchoc/toolkit/DChocByteArray;->readByte()B

    invoke-virtual {v0}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    invoke-static {v0}, Lcom/dchoc/spriteobject/DavinciUtilities;->getBundleState(I)I

    move-result v0

    if-nez v0, :cond_8

    const/4 v0, 0x1

    const/4 v1, 0x2

    aput v1, v4, v0

    const/4 v0, 0x0

    aput v3, v4, v0

    move-object v0, v4

    goto :goto_2

    :cond_5
    if-eq p1, v10, :cond_6

    invoke-static {}, Lcom/dchoc/iphonewrappers/DeviceWrapper;->useHDGraphics()Z

    move-result v1

    if-nez v1, :cond_7

    if-eq p1, v11, :cond_7

    :cond_6
    const/4 v0, 0x0

    aput v3, v4, v0

    const/4 v0, 0x1

    const/4 v1, 0x1

    aput v1, v4, v0

    move-object v0, v4

    goto :goto_2

    :cond_7
    const/4 v1, 0x0

    aput v0, v4, v1

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->getResourceByteArray(I)Lcom/dchoc/toolkit/DChocByteArray;
    :try_end_0
    .catch Ljava/io/EOFException; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v0

    goto :goto_3

    :catch_0
    move-exception v0

    :cond_8
    move-object v0, v4

    goto :goto_2

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
        :pswitch_2
    .end packed-switch
.end method

.method public static getVersionText(I)Ljava/lang/String;
    .locals 6

    const/4 v5, 0x0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, ""

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x3

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "_"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    add-int/lit8 v2, v2, -0x3

    invoke-virtual {v0, v5, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    add-int/lit8 v2, v2, -0x3

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    invoke-virtual {v0, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "_"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    add-int/lit8 v2, v2, -0x3

    invoke-virtual {v0, v5, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static hasNestedAnimations(Lcom/dchoc/spriteobject/Animation;I)Z
    .locals 1

    invoke-virtual {p0, p1}, Lcom/dchoc/spriteobject/Animation;->hasNestedAnimations(I)Z

    move-result v0

    return v0
.end method

.method public static initialize()V
    .locals 1

    :try_start_0
    invoke-static {}, Lcom/dchoc/spriteobject/DavinciUtilities;->textureInit()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    invoke-static {}, Lcom/dchoc/spriteobject/ServerAssetLoader;->init()V

    return-void

    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method public static interpolateColor(IIII)I
    .locals 6

    const v5, 0xff00

    ushr-int/lit8 v0, p0, 0x18

    ushr-int/lit8 v1, p1, 0x18

    invoke-static {v0, v1, p2, p3}, Lcom/dchoc/spriteobject/DavinciUtilities;->interpolateValue(IIII)I

    move-result v0

    shr-int/lit8 v1, p0, 0x10

    and-int/lit16 v1, v1, 0xff

    shr-int/lit8 v2, p1, 0x10

    and-int/lit16 v2, v2, 0xff

    invoke-static {v1, v2, p2, p3}, Lcom/dchoc/spriteobject/DavinciUtilities;->interpolateValue(IIII)I

    move-result v1

    and-int v2, p0, v5

    and-int v3, p1, v5

    invoke-static {v2, v3, p2, p3}, Lcom/dchoc/spriteobject/DavinciUtilities;->interpolateValue(IIII)I

    move-result v2

    and-int/lit16 v3, p0, 0xff

    and-int/lit16 v4, p1, 0xff

    invoke-static {v3, v4, p2, p3}, Lcom/dchoc/spriteobject/DavinciUtilities;->interpolateValue(IIII)I

    move-result v3

    shl-int/lit8 v0, v0, 0x18

    shl-int/lit8 v1, v1, 0x10

    or-int/2addr v0, v1

    and-int v1, v2, v5

    or-int/2addr v0, v1

    or-int/2addr v0, v3

    return v0
.end method

.method public static interpolateValue(IIII)I
    .locals 1

    sub-int v0, p1, p0

    mul-int/2addr v0, p2

    div-int/2addr v0, p3

    add-int/2addr v0, p0

    return v0
.end method

.method private static isTextureReferenced(I)Z
    .locals 4

    sget-object v0, Lcom/dchoc/spriteobject/DavinciUtilities;->smImages:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    :cond_0
    add-int/lit8 v0, v0, -0x1

    if-ltz v0, :cond_1

    sget-object v1, Lcom/dchoc/spriteobject/DavinciUtilities;->smImageIDs:[I

    aget v1, v1, v0

    const/4 v2, -0x1

    if-le v1, v2, :cond_0

    sget-object v1, Lcom/dchoc/spriteobject/DavinciUtilities;->smImageIDs:[I

    aget v1, v1, v0

    shr-int/lit8 v2, v1, 0x14

    const v3, 0xfffff

    and-int/2addr v1, v3

    shr-int/lit8 v3, v1, 0xe

    and-int/lit16 v1, v1, 0x3fff

    sget-object v1, Lcom/dchoc/spriteobject/DavinciUtilities;->smTextureIndexes:[[I

    aget-object v1, v1, v2

    add-int/lit8 v2, v3, -0x1

    aget v1, v1, v2

    if-ne v1, p0, :cond_0

    sget-object v1, Lcom/dchoc/spriteobject/DavinciUtilities;->smImageReferences:[S

    aget-short v1, v1, v0

    if-lez v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public static loadAnimation(I)Lcom/dchoc/spriteobject/Animation;
    .locals 1

    const/4 v0, 0x0

    invoke-static {p0, v0, v0}, Lcom/dchoc/spriteobject/DavinciUtilities;->loadAnimation(IZI)Lcom/dchoc/spriteobject/Animation;

    move-result-object v0

    return-object v0
.end method

.method public static loadAnimation(IZI)Lcom/dchoc/spriteobject/Animation;
    .locals 1

    const/4 v0, 0x1

    invoke-static {p0, p1, p2, v0}, Lcom/dchoc/spriteobject/DavinciUtilities;->loadAnimation(IZIZ)Lcom/dchoc/spriteobject/Animation;

    move-result-object v0

    return-object v0
.end method

.method public static loadAnimation(IZIZ)Lcom/dchoc/spriteobject/Animation;
    .locals 2

    if-eqz p1, :cond_0

    :goto_0
    const/4 v1, 0x0

    :try_start_0
    new-instance v0, Lcom/dchoc/spriteobject/Animation;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/dchoc/spriteobject/Animation;-><init>(IZIZ)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :goto_1
    return-object v0

    :cond_0
    invoke-static {}, Lcom/dchoc/spriteobject/DavinciUtilities;->resetLoading()V

    goto :goto_0

    :catch_0
    move-exception v0

    move-object v0, v1

    goto :goto_1
.end method

.method public static loadAnimationIntoCache(IZIF)I
    .locals 11

    const/4 v1, 0x0

    const/16 v2, 0xff0

    const/4 v3, 0x0

    sget-object v0, Lcom/dchoc/spriteobject/DavinciUtilities;->smSpriteObjectID:[I

    if-nez v0, :cond_0

    new-array v0, v2, [I

    sput-object v0, Lcom/dchoc/spriteobject/DavinciUtilities;->smSpriteObjectID:[I

    new-array v0, v2, [S

    sput-object v0, Lcom/dchoc/spriteobject/DavinciUtilities;->smSpriteObjectReference:[S

    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0, v2}, Ljava/util/Vector;-><init>(I)V

    sput-object v0, Lcom/dchoc/spriteobject/DavinciUtilities;->smSpriteObjectCache:Ljava/util/Vector;

    :cond_0
    invoke-static {p0, p2, p3}, Lcom/dchoc/spriteobject/DavinciUtilities;->getUnlinkedRID(IIF)[I

    move-result-object v0

    aget v4, v0, v3

    const/4 v2, 0x1

    aget v0, v0, v2

    int-to-float v5, v0

    sget-object v0, Lcom/dchoc/spriteobject/DavinciUtilities;->smSpriteObjectCache:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v6

    move v0, v3

    :goto_0
    if-ge v0, v6, :cond_9

    sget-object v2, Lcom/dchoc/spriteobject/DavinciUtilities;->smSpriteObjectID:[I

    aget v2, v2, v0

    if-ne v4, v2, :cond_7

    sget-object v2, Lcom/dchoc/spriteobject/DavinciUtilities;->smSpriteObjectCache:Ljava/util/Vector;

    invoke-virtual {v2, v0}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_7

    invoke-static {v0}, Lcom/dchoc/spriteobject/DavinciUtilities;->getSpriteObjectFromCache(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/SpriteObject;->getCurrentAnimationData()Lcom/dchoc/spriteobject/Animation;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/Animation;->clone()Lcom/dchoc/spriteobject/Animation;

    move-result-object v2

    invoke-virtual {v2, v5}, Lcom/dchoc/spriteobject/Animation;->setCustomScaleValue(F)V

    new-instance v0, Lcom/dchoc/spriteobject/SpriteObject;

    invoke-direct {v0, v2}, Lcom/dchoc/spriteobject/SpriteObject;-><init>(Lcom/dchoc/spriteobject/Animation;)V

    :goto_1
    move v2, v3

    :goto_2
    if-ge v2, v6, :cond_1

    sget-object v7, Lcom/dchoc/spriteobject/DavinciUtilities;->smSpriteObjectCache:Ljava/util/Vector;

    invoke-virtual {v7, v2}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v7

    if-nez v7, :cond_8

    :cond_1
    sget-object v7, Lcom/dchoc/spriteobject/DavinciUtilities;->smSpriteObjectID:[I

    array-length v7, v7

    if-lt v2, v7, :cond_2

    sget-object v7, Lcom/dchoc/spriteobject/DavinciUtilities;->smSpriteObjectID:[I

    array-length v7, v7

    shl-int/lit8 v8, v7, 0x1

    new-array v9, v8, [S

    new-array v8, v8, [I

    sget-object v10, Lcom/dchoc/spriteobject/DavinciUtilities;->smSpriteObjectReference:[S

    invoke-static {v10, v3, v9, v3, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    sget-object v10, Lcom/dchoc/spriteobject/DavinciUtilities;->smSpriteObjectID:[I

    invoke-static {v10, v3, v8, v3, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    sput-object v9, Lcom/dchoc/spriteobject/DavinciUtilities;->smSpriteObjectReference:[S

    sput-object v8, Lcom/dchoc/spriteobject/DavinciUtilities;->smSpriteObjectID:[I

    :cond_2
    if-ne v2, v6, :cond_3

    sget-object v6, Lcom/dchoc/spriteobject/DavinciUtilities;->smSpriteObjectCache:Ljava/util/Vector;

    invoke-virtual {v6, v1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    :cond_3
    sget-object v1, Lcom/dchoc/spriteobject/DavinciUtilities;->smTempSpriteObject:Ljava/lang/Object;

    if-nez v1, :cond_4

    new-instance v1, Ljava/lang/Object;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    sput-object v1, Lcom/dchoc/spriteobject/DavinciUtilities;->smTempSpriteObject:Ljava/lang/Object;

    :cond_4
    if-nez v0, :cond_6

    sget-object v0, Lcom/dchoc/spriteobject/DavinciUtilities;->smSpriteObjectCache:Ljava/util/Vector;

    sget-object v1, Lcom/dchoc/spriteobject/DavinciUtilities;->smTempSpriteObject:Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Ljava/util/Vector;->setElementAt(Ljava/lang/Object;I)V

    invoke-static {v4, p1, p2, v3}, Lcom/dchoc/spriteobject/DavinciUtilities;->loadAnimation(IZIZ)Lcom/dchoc/spriteobject/Animation;

    move-result-object v1

    const/high16 v0, 0x3f800000    # 1.0f

    cmpl-float v0, v5, v0

    if-eqz v0, :cond_5

    invoke-virtual {v1, v5}, Lcom/dchoc/spriteobject/Animation;->setCustomScaleValue(F)V

    :cond_5
    new-instance v0, Lcom/dchoc/spriteobject/SpriteObject;

    invoke-direct {v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;-><init>(Lcom/dchoc/spriteobject/Animation;)V

    :cond_6
    const/4 v1, -0x2

    invoke-virtual {v0, v3, v1, v3}, Lcom/dchoc/spriteobject/SpriteObject;->setAnimation(IIZ)V

    sget-object v1, Lcom/dchoc/spriteobject/DavinciUtilities;->smSpriteObjectCache:Ljava/util/Vector;

    invoke-virtual {v1, v0, v2}, Ljava/util/Vector;->setElementAt(Ljava/lang/Object;I)V

    sget-object v0, Lcom/dchoc/spriteobject/DavinciUtilities;->smSpriteObjectID:[I

    aput v4, v0, v2

    return v2

    :cond_7
    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_0

    :cond_8
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    :cond_9
    move-object v0, v1

    goto :goto_1
.end method

.method public static loadAnimations([I)[Lcom/dchoc/spriteobject/Animation;
    .locals 1

    const/4 v0, 0x0

    invoke-static {p0, v0, v0}, Lcom/dchoc/spriteobject/DavinciUtilities;->loadAnimations([IZI)[Lcom/dchoc/spriteobject/Animation;

    move-result-object v0

    return-object v0
.end method

.method public static loadAnimations([IZI)[Lcom/dchoc/spriteobject/Animation;
    .locals 3

    array-length v0, p0

    new-array v1, v0, [Lcom/dchoc/spriteobject/Animation;

    const/4 v0, 0x0

    :goto_0
    array-length v2, p0

    if-ge v0, v2, :cond_0

    aget v2, p0, v0

    invoke-static {v2, p1, p2}, Lcom/dchoc/spriteobject/DavinciUtilities;->loadAnimation(IZI)Lcom/dchoc/spriteobject/Animation;

    move-result-object v2

    aput-object v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-object v1
.end method

.method public static loadImageIntoCache(IIIIZ[I)Z
    .locals 9

    const/4 v4, -0x1

    const/4 v2, 0x1

    const/4 v1, 0x0

    aput v1, p5, v2

    const/16 v0, 0xfd

    if-ne p1, v0, :cond_0

    :cond_0
    add-int/lit8 v0, p3, -0x1

    shl-int/lit8 v0, v0, 0x8

    or-int v3, v0, v1

    invoke-static {p0, p1, v3}, Lcom/dchoc/spriteobject/DavinciUtilities;->findIndex(III)I

    move-result v0

    if-ne v0, v4, :cond_7

    invoke-static {v4, v1, v1}, Lcom/dchoc/spriteobject/DavinciUtilities;->findIndex(III)I

    move-result v0

    if-eq v0, v4, :cond_5

    :goto_0
    sget v4, Lcom/dchoc/spriteobject/DavinciUtilities;->TRACK_PIXELDATA:I

    if-ne v4, p0, :cond_1

    sput v0, Lcom/dchoc/spriteobject/DavinciUtilities;->TRACK_IMAGEINDEX:I

    :cond_1
    sget v4, Lcom/dchoc/spriteobject/DavinciUtilities;->TRACK_IMAGEINDEX:I

    if-ne v4, v0, :cond_2

    :cond_2
    sget-object v4, Lcom/dchoc/spriteobject/DavinciUtilities;->smImageIDs:[I

    aput p0, v4, v0

    sget-object v4, Lcom/dchoc/spriteobject/DavinciUtilities;->smPaletteIndices:[B

    int-to-byte v5, p1

    aput-byte v5, v4, v0

    sget-object v4, Lcom/dchoc/spriteobject/DavinciUtilities;->smImageTransformation:[S

    int-to-short v3, v3

    aput-short v3, v4, v0

    sget-object v3, Lcom/dchoc/spriteobject/DavinciUtilities;->smImages:Ljava/util/Vector;

    invoke-virtual {v3}, Ljava/util/Vector;->size()I

    move-result v3

    if-ne v0, v3, :cond_3

    sget-object v3, Lcom/dchoc/spriteobject/DavinciUtilities;->smImages:Ljava/util/Vector;

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    :cond_3
    if-eqz p4, :cond_b

    invoke-static {v1}, Lcom/dchoc/idead/Profiler;->stopTimer(I)V

    shl-int/lit8 v3, p3, 0xa

    invoke-static {p0, p1, v1, v3}, Lcom/dchoc/spriteobject/DavinciUtilities;->loadTextureImage(IIII)Lcom/dchoc/opengl/OGLRegion;

    move-result-object v3

    sget v4, Lcom/dchoc/spriteobject/DavinciUtilities;->TRACK_PIXELDATA:I

    if-ne v4, p0, :cond_4

    if-eqz v3, :cond_4

    :cond_4
    if-eqz v3, :cond_a

    sget-object v4, Lcom/dchoc/spriteobject/DavinciUtilities;->smImages:Ljava/util/Vector;

    invoke-virtual {v4, v3, v0}, Ljava/util/Vector;->setElementAt(Ljava/lang/Object;I)V

    invoke-static {v1}, Lcom/dchoc/idead/Profiler;->startTimer(I)V

    :goto_1
    aput v0, p5, v1

    aput p2, p5, v2

    move v0, v2

    :goto_2
    return v0

    :cond_5
    sget-object v0, Lcom/dchoc/spriteobject/DavinciUtilities;->smImages:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    sget-object v4, Lcom/dchoc/spriteobject/DavinciUtilities;->smImageIDs:[I

    array-length v4, v4

    if-lt v0, v4, :cond_6

    shl-int/lit8 v4, v0, 0x1

    new-array v4, v4, [I

    shl-int/lit8 v5, v0, 0x1

    new-array v5, v5, [B

    shl-int/lit8 v6, v0, 0x1

    new-array v6, v6, [S

    shl-int/lit8 v7, v0, 0x1

    new-array v7, v7, [S

    sget-object v8, Lcom/dchoc/spriteobject/DavinciUtilities;->smImageIDs:[I

    invoke-static {v8, v1, v4, v1, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    sget-object v8, Lcom/dchoc/spriteobject/DavinciUtilities;->smPaletteIndices:[B

    invoke-static {v8, v1, v5, v1, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    sget-object v8, Lcom/dchoc/spriteobject/DavinciUtilities;->smImageReferences:[S

    invoke-static {v8, v1, v6, v1, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    sget-object v8, Lcom/dchoc/spriteobject/DavinciUtilities;->smImageTransformation:[S

    invoke-static {v8, v1, v7, v1, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    sput-object v4, Lcom/dchoc/spriteobject/DavinciUtilities;->smImageIDs:[I

    sput-object v5, Lcom/dchoc/spriteobject/DavinciUtilities;->smPaletteIndices:[B

    sput-object v6, Lcom/dchoc/spriteobject/DavinciUtilities;->smImageReferences:[S

    sput-object v7, Lcom/dchoc/spriteobject/DavinciUtilities;->smImageTransformation:[S

    :cond_6
    sget-object v4, Lcom/dchoc/spriteobject/DavinciUtilities;->smImageReferences:[S

    aput-short v1, v4, v0

    goto/16 :goto_0

    :cond_7
    sget v3, Lcom/dchoc/spriteobject/DavinciUtilities;->TRACK_PIXELDATA:I

    if-ne v3, p0, :cond_9

    :cond_8
    :goto_3
    aput v0, p5, v1

    aput p2, p5, v2

    move v0, v2

    goto :goto_2

    :cond_9
    sget v3, Lcom/dchoc/spriteobject/DavinciUtilities;->TRACK_IMAGEINDEX:I

    if-ne v3, v0, :cond_8

    goto :goto_3

    :cond_a
    move v0, v1

    goto :goto_2

    :cond_b
    invoke-static {v0, p0, p1, v1, p3}, Lcom/dchoc/spriteobject/DavinciUtilities;->addImageToLoadList(IIIII)V

    goto :goto_1
.end method

.method public static loadNext()V
    .locals 6

    sget v0, Lcom/dchoc/spriteobject/DavinciUtilities;->smCurrentLoadingStep:I

    mul-int/lit8 v0, v0, 0x5

    sget-object v1, Lcom/dchoc/spriteobject/DavinciUtilities;->smImageHandles:[I

    add-int/lit8 v2, v0, 0x1

    aget v0, v1, v0

    invoke-static {v0}, Lcom/dchoc/spriteobject/DavinciUtilities;->getImageFromCache(I)Lcom/dchoc/opengl/OGLRegion;

    move-result-object v1

    if-nez v1, :cond_0

    sget-object v1, Lcom/dchoc/spriteobject/DavinciUtilities;->smImageHandles:[I

    add-int/lit8 v3, v2, 0x1

    aget v1, v1, v2

    sget-object v2, Lcom/dchoc/spriteobject/DavinciUtilities;->smImageHandles:[I

    add-int/lit8 v4, v3, 0x1

    aget v2, v2, v3

    sget-object v3, Lcom/dchoc/spriteobject/DavinciUtilities;->smImageHandles:[I

    add-int/lit8 v5, v4, 0x1

    aget v3, v3, v4

    sget-object v4, Lcom/dchoc/spriteobject/DavinciUtilities;->smImageHandles:[I

    aget v4, v4, v5

    shl-int/lit8 v4, v4, 0xa

    invoke-static {v1, v2, v3, v4}, Lcom/dchoc/spriteobject/DavinciUtilities;->loadTextureImage(IIII)Lcom/dchoc/opengl/OGLRegion;

    move-result-object v1

    sget-object v2, Lcom/dchoc/spriteobject/DavinciUtilities;->smImages:Ljava/util/Vector;

    invoke-virtual {v2, v1, v0}, Ljava/util/Vector;->setElementAt(Ljava/lang/Object;I)V

    :cond_0
    sget v0, Lcom/dchoc/spriteobject/DavinciUtilities;->smCurrentLoadingStep:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Lcom/dchoc/spriteobject/DavinciUtilities;->smCurrentLoadingStep:I

    sget v0, Lcom/dchoc/spriteobject/DavinciUtilities;->smCurrentLoadingStep:I

    sget v1, Lcom/dchoc/spriteobject/DavinciUtilities;->smImageHandlesSize:I

    if-ne v0, v1, :cond_1

    invoke-static {}, Lcom/dchoc/spriteobject/DavinciUtilities;->clearImageLoadingList()V

    :cond_1
    return-void
.end method

.method private static loadTextureImage(IIII)Lcom/dchoc/opengl/OGLRegion;
    .locals 7

    shr-int/lit8 v0, p0, 0x14

    const v1, 0xfffff

    and-int/2addr v1, p0

    shr-int/lit8 v2, v1, 0xe

    and-int/lit16 v1, v1, 0x3fff

    sget-object v3, Lcom/dchoc/spriteobject/DavinciUtilities;->smTextureIndexes:[[I

    aget-object v3, v3, v0

    add-int/lit8 v4, v2, -0x1

    aget v3, v3, v4

    sget-object v4, Lcom/dchoc/spriteobject/DavinciUtilities;->smTextureImage:[Lcom/dchoc/opengl/OGLTexture;

    aget-object v4, v4, v3

    if-nez v4, :cond_0

    sget-object v4, Lcom/dchoc/spriteobject/DavinciUtilities;->smTextureImage:[Lcom/dchoc/opengl/OGLTexture;

    invoke-static {v0, v2, p1, p2, p3}, Lcom/dchoc/spriteobject/DavinciUtilities;->getImage(IIIII)Lcom/dchoc/opengl/OGLTexture;

    move-result-object v0

    aput-object v0, v4, v3

    :cond_0
    sget-object v0, Lcom/dchoc/spriteobject/DavinciUtilities;->smTextureImage:[Lcom/dchoc/opengl/OGLTexture;

    aget-object v0, v0, v3

    if-nez v0, :cond_1

    const/4 v0, 0x0

    :goto_0
    return-object v0

    :cond_1
    sget-object v0, Lcom/dchoc/spriteobject/DavinciUtilities;->smTextureCoordinate:[[S

    aget-object v5, v0, v3

    mul-int/lit8 v6, v1, 0x4

    new-instance v0, Lcom/dchoc/opengl/OGLRegion;

    sget-object v1, Lcom/dchoc/spriteobject/DavinciUtilities;->smTextureImage:[Lcom/dchoc/opengl/OGLTexture;

    aget-object v1, v1, v3

    aget-short v2, v5, v6

    add-int/lit8 v3, v6, 0x1

    aget-short v3, v5, v3

    add-int/lit8 v4, v6, 0x2

    aget-short v4, v5, v4

    add-int/lit8 v6, v6, 0x3

    aget-short v5, v5, v6

    invoke-direct/range {v0 .. v5}, Lcom/dchoc/opengl/OGLRegion;-><init>(Lcom/dchoc/opengl/OGLTexture;IIII)V

    goto :goto_0
.end method

.method public static modRefCounters(Lcom/dchoc/spriteobject/Animation;I)V
    .locals 8

    const/4 v1, 0x0

    if-eqz p0, :cond_7

    invoke-virtual {p0}, Lcom/dchoc/spriteobject/Animation;->getFrameCount()I

    move-result v0

    :goto_0
    add-int/lit8 v3, v0, -0x1

    if-ltz v3, :cond_7

    invoke-virtual {p0, v3}, Lcom/dchoc/spriteobject/Animation;->isFrameReference(I)Z

    move-result v0

    if-eqz v0, :cond_0

    move v0, v3

    goto :goto_0

    :cond_0
    invoke-virtual {p0, v3}, Lcom/dchoc/spriteobject/Animation;->getFrame(I)Lcom/dchoc/spriteobject/AnimationFrame;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/AnimationFrame;->getRenderables()[[I

    move-result-object v4

    array-length v0, v4

    :goto_1
    add-int/lit8 v2, v0, -0x1

    if-ltz v2, :cond_6

    aget-object v5, v4, v2

    aget v0, v5, v1

    const/4 v6, 0x1

    if-ne v0, v6, :cond_4

    const/4 v0, 0x3

    aget v5, v5, v0

    sget-object v0, Lcom/dchoc/spriteobject/DavinciUtilities;->smImageReferences:[S

    aget-short v0, v0, v5

    add-int/2addr v0, p1

    if-gez v0, :cond_1

    move v0, v1

    :cond_1
    sget-object v6, Lcom/dchoc/spriteobject/DavinciUtilities;->smImageReferences:[S

    int-to-short v0, v0

    aput-short v0, v6, v5

    sget-object v0, Lcom/dchoc/spriteobject/DavinciUtilities;->smImageIDs:[I

    aget v0, v0, v5

    sget v6, Lcom/dchoc/spriteobject/DavinciUtilities;->TRACK_PIXELDATA:I

    if-ne v0, v6, :cond_2

    :cond_2
    sget v0, Lcom/dchoc/spriteobject/DavinciUtilities;->TRACK_IMAGEINDEX:I

    if-ne v5, v0, :cond_3

    :cond_3
    :goto_2
    move v0, v2

    goto :goto_1

    :cond_4
    const/16 v6, 0x9

    if-ne v0, v6, :cond_5

    const/4 v0, 0x4

    aget v0, v5, v0

    invoke-static {v0, p1}, Lcom/dchoc/spriteobject/DavinciUtilities;->animRefChange(II)V

    goto :goto_2

    :cond_5
    const/16 v6, 0xa

    if-ne v0, v6, :cond_3

    const/4 v0, 0x2

    aget v6, v5, v0

    move v0, v1

    :goto_3
    if-ge v0, v6, :cond_3

    add-int/lit8 v7, v0, 0x3

    aget v7, v5, v7

    invoke-static {v7, p1}, Lcom/dchoc/spriteobject/DavinciUtilities;->animRefChange(II)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_3

    :cond_6
    move v0, v3

    goto :goto_0

    :cond_7
    return-void
.end method

.method private static putImageToCache(Lcom/dchoc/opengl/OGLRegion;IIIII)V
    .locals 2

    sget-object v0, Lcom/dchoc/spriteobject/DavinciUtilities;->smImageCache:Ljava/util/Hashtable;

    if-nez v0, :cond_0

    new-instance v0, Ljava/util/Hashtable;

    invoke-direct {v0}, Ljava/util/Hashtable;-><init>()V

    sput-object v0, Lcom/dchoc/spriteobject/DavinciUtilities;->smImageCache:Ljava/util/Hashtable;

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lcom/dchoc/spriteobject/DavinciUtilities;->smImageCache:Ljava/util/Hashtable;

    invoke-virtual {v1, v0, p0}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public static readTextureBundleData(Lcom/dchoc/toolkit/IByteArray;Z)I
    .locals 10

    const/4 v3, -0x1

    const/4 v1, 0x1

    const/4 v4, 0x0

    :try_start_0
    invoke-interface {p0}, Lcom/dchoc/toolkit/IByteArray;->readInt()I

    move-result v2

    invoke-interface {p0}, Lcom/dchoc/toolkit/IByteArray;->readInt()I

    invoke-interface {p0}, Lcom/dchoc/toolkit/IByteArray;->readByte()B

    sget-object v0, Lcom/dchoc/spriteobject/DavinciUtilities;->smBundleType:[B

    aget-byte v0, v0, v2

    if-ne v0, v1, :cond_2

    move v0, v1

    :goto_0
    if-eqz p1, :cond_0

    move v0, v1

    :cond_0
    if-eqz v0, :cond_1

    :cond_1
    invoke-interface {p0}, Lcom/dchoc/toolkit/IByteArray;->readByte()B

    move-result v6

    invoke-interface {p0}, Lcom/dchoc/toolkit/IByteArray;->readShort()S

    move-result v7

    sget-object v5, Lcom/dchoc/spriteobject/DavinciUtilities;->smTextureIndexes:[[I

    new-array v8, v7, [I

    aput-object v8, v5, v2

    move v5, v4

    :goto_1
    if-ge v5, v7, :cond_3

    sget-object v8, Lcom/dchoc/spriteobject/DavinciUtilities;->smTextureIndexes:[[I

    aget-object v8, v8, v2

    sget v9, Lcom/dchoc/spriteobject/DavinciUtilities;->smTextureCounter:I

    aput v9, v8, v5

    sget v8, Lcom/dchoc/spriteobject/DavinciUtilities;->smTextureCounter:I

    invoke-static {p0, v8}, Lcom/dchoc/spriteobject/DavinciUtilities;->readTextureData(Lcom/dchoc/toolkit/IByteArray;I)V

    sget v8, Lcom/dchoc/spriteobject/DavinciUtilities;->smTextureCounter:I

    add-int/lit8 v8, v8, 0x1

    sput v8, Lcom/dchoc/spriteobject/DavinciUtilities;->smTextureCounter:I

    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_2
    move v0, v4

    goto :goto_0

    :cond_3
    if-eqz v0, :cond_4

    move v0, v4

    :goto_2
    if-ge v0, v7, :cond_4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v8, Lcom/dchoc/spriteobject/ServerBundle;->SERVER_FILES_LOCALPATH_PREFIX:Ljava/lang/String;

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v8, "bundle_"

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v8, "--"

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    sget-object v8, Lcom/dchoc/spriteobject/DavinciUtilities;->smBundleVersions:[I

    aget v8, v8, v2

    invoke-static {v8}, Lcom/dchoc/spriteobject/DavinciUtilities;->getVersionText(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v8, "--"

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    add-int/lit8 v8, v0, 0x1

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v8, ".png"

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/dchoc/iphonewrappers/FileWrapper;->fileExists(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_5

    move v1, v4

    :cond_4
    if-eqz v1, :cond_6

    sget-object v0, Lcom/dchoc/spriteobject/DavinciUtilities;->smBundleColorDepth:[B

    aput-byte v6, v0, v2

    move v0, v2

    :goto_3
    return v0

    :cond_5
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    :cond_6
    move v0, v4

    :goto_4
    if-ge v0, v7, :cond_7

    sget-object v1, Lcom/dchoc/spriteobject/DavinciUtilities;->smTextureCoordinate:[[S

    sget-object v4, Lcom/dchoc/spriteobject/DavinciUtilities;->smTextureIndexes:[[I

    aget-object v4, v4, v2

    aget v4, v4, v0

    const/4 v5, 0x0

    aput-object v5, v1, v4
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 v0, v0, 0x1

    goto :goto_4

    :cond_7
    move v0, v3

    goto :goto_3

    :catch_0
    move-exception v0

    move v0, v3

    goto :goto_3
.end method

.method private static readTextureData(Lcom/dchoc/toolkit/IByteArray;I)V
    .locals 6

    :try_start_0
    invoke-interface {p0}, Lcom/dchoc/toolkit/IByteArray;->readShort()S

    move-result v1

    sget-object v0, Lcom/dchoc/spriteobject/DavinciUtilities;->smTextureCoordinate:[[S

    mul-int/lit8 v2, v1, 0x4

    new-array v2, v2, [S

    aput-object v2, v0, p1

    const/4 v0, 0x0

    :goto_0
    if-ge v0, v1, :cond_0

    mul-int/lit8 v2, v0, 0x4

    sget-object v3, Lcom/dchoc/spriteobject/DavinciUtilities;->smTextureCoordinate:[[S

    aget-object v3, v3, p1

    invoke-interface {p0}, Lcom/dchoc/toolkit/IByteArray;->readShort()S

    move-result v4

    aput-short v4, v3, v2

    add-int/lit8 v4, v2, 0x1

    invoke-interface {p0}, Lcom/dchoc/toolkit/IByteArray;->readShort()S

    move-result v5

    aput-short v5, v3, v4

    add-int/lit8 v4, v2, 0x2

    invoke-interface {p0}, Lcom/dchoc/toolkit/IByteArray;->readShort()S

    move-result v5

    aput-short v5, v3, v4

    add-int/lit8 v2, v2, 0x3

    invoke-interface {p0}, Lcom/dchoc/toolkit/IByteArray;->readShort()S

    move-result v4

    aput-short v4, v3, v2
    :try_end_0
    .catch Ljava/io/EOFException; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :catch_0
    move-exception v0

    :cond_0
    return-void
.end method

.method public static releaseUnreferencedImages()V
    .locals 4

    const/4 v3, 0x0

    sget-object v0, Lcom/dchoc/spriteobject/DavinciUtilities;->smImages:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    :cond_0
    :goto_0
    add-int/lit8 v0, v0, -0x1

    if-ltz v0, :cond_2

    sget-object v1, Lcom/dchoc/spriteobject/DavinciUtilities;->smImageReferences:[S

    aget-short v1, v1, v0

    if-nez v1, :cond_0

    invoke-static {v0}, Lcom/dchoc/spriteobject/DavinciUtilities;->getImageFromCache(I)Lcom/dchoc/opengl/OGLRegion;

    move-result-object v1

    if-eqz v1, :cond_0

    sget v1, Lcom/dchoc/spriteobject/DavinciUtilities;->TRACK_IMAGEINDEX:I

    if-ne v0, v1, :cond_1

    :cond_1
    sget-object v1, Lcom/dchoc/spriteobject/DavinciUtilities;->smImages:Ljava/util/Vector;

    invoke-virtual {v1, v3, v0}, Ljava/util/Vector;->setElementAt(Ljava/lang/Object;I)V

    sget-object v1, Lcom/dchoc/spriteobject/DavinciUtilities;->smImageIDs:[I

    const/4 v2, -0x1

    aput v2, v1, v0

    goto :goto_0

    :cond_2
    sget-object v0, Lcom/dchoc/spriteobject/DavinciUtilities;->smTextureImage:[Lcom/dchoc/opengl/OGLTexture;

    array-length v0, v0

    :cond_3
    :goto_1
    add-int/lit8 v0, v0, -0x1

    if-ltz v0, :cond_4

    sget-object v1, Lcom/dchoc/spriteobject/DavinciUtilities;->smTextureImage:[Lcom/dchoc/opengl/OGLTexture;

    aget-object v1, v1, v0

    if-eqz v1, :cond_3

    invoke-static {v0}, Lcom/dchoc/spriteobject/DavinciUtilities;->isTextureReferenced(I)Z

    move-result v1

    if-nez v1, :cond_3

    sget-object v1, Lcom/dchoc/spriteobject/DavinciUtilities;->smTextureImage:[Lcom/dchoc/opengl/OGLTexture;

    aget-object v1, v1, v0

    invoke-static {v1}, Lcom/dchoc/opengl/OGLTextureManager;->unloadTexture(Lcom/dchoc/opengl/OGLTexture;)V

    sget-object v1, Lcom/dchoc/spriteobject/DavinciUtilities;->smTextureImage:[Lcom/dchoc/opengl/OGLTexture;

    aput-object v3, v1, v0

    goto :goto_1

    :cond_4
    return-void
.end method

.method public static resetLoading()V
    .locals 1

    const/4 v0, 0x0

    sput v0, Lcom/dchoc/spriteobject/DavinciUtilities;->smCurrentLoadingStep:I

    return-void
.end method

.method private static scalePixelBuffer([IIII)[I
    .locals 10

    const/4 v1, 0x0

    invoke-static {p1, p3}, Lcom/dchoc/spriteobject/DavinciUtilities;->getScaledValue(II)I

    move-result v5

    invoke-static {p2, p3}, Lcom/dchoc/spriteobject/DavinciUtilities;->getScaledValue(II)I

    move-result v6

    mul-int v0, v5, v6

    new-array v7, v0, [I

    move v4, v1

    move v0, v1

    :goto_0
    if-ge v4, v6, :cond_1

    mul-int v2, v4, p2

    div-int/2addr v2, v6

    mul-int v8, v2, p1

    move v2, v0

    move v0, v1

    :goto_1
    if-ge v0, v5, :cond_0

    add-int/lit8 v3, v2, 0x1

    mul-int v9, v0, p1

    div-int/2addr v9, v5

    add-int/2addr v9, v8

    aget v9, p0, v9

    aput v9, v7, v2

    add-int/lit8 v0, v0, 0x1

    move v2, v3

    goto :goto_1

    :cond_0
    add-int/lit8 v0, v4, 0x1

    move v4, v0

    move v0, v2

    goto :goto_0

    :cond_1
    return-object v7
.end method

.method public static setBundleState(II)V
    .locals 1

    sget-object v0, Lcom/dchoc/spriteobject/DavinciUtilities;->smBundleStates:[I

    aput p1, v0, p0

    return-void
.end method

.method public static setServerTextureData(I[I)V
    .locals 2

    sget-object v0, Lcom/dchoc/spriteobject/DavinciUtilities;->smBundleStates:[I

    aget v0, v0, p0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    sget-object v0, Lcom/dchoc/spriteobject/DavinciUtilities;->smBundleStates:[I

    const/4 v1, 0x0

    aput v1, v0, p0

    :cond_0
    return-void
.end method

.method public static swap([IIII)V
    .locals 2

    :goto_0
    add-int/lit8 p3, p3, -0x1

    if-ltz p3, :cond_0

    aget v0, p0, p1

    aget v1, p0, p2

    aput v1, p0, p1

    aput v0, p0, p2

    add-int/lit8 p1, p1, 0x1

    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private static textureInit()V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v8, 0x1

    const/4 v1, 0x0

    invoke-static {}, Lcom/dchoc/iphonewrappers/DeviceWrapper;->checkVGASupport()V

    const-string v0, "bundle_0/0"

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->getResourceByteArray(Ljava/lang/String;)Lcom/dchoc/toolkit/DChocByteArray;

    move-result-object v0

    invoke-interface {v0}, Lcom/dchoc/toolkit/IByteArray;->readInt()I

    move-result v3

    invoke-interface {v0}, Lcom/dchoc/toolkit/IByteArray;->readShort()S

    invoke-interface {v0}, Lcom/dchoc/toolkit/IByteArray;->readShort()S

    move-result v0

    new-array v2, v3, [I

    sput-object v2, Lcom/dchoc/spriteobject/DavinciUtilities;->smBundleStates:[I

    new-array v2, v3, [B

    sput-object v2, Lcom/dchoc/spriteobject/DavinciUtilities;->smBundleColorDepth:[B

    add-int/lit8 v2, v0, 0x20

    new-array v2, v2, [Lcom/dchoc/opengl/OGLTexture;

    sput-object v2, Lcom/dchoc/spriteobject/DavinciUtilities;->smTextureImage:[Lcom/dchoc/opengl/OGLTexture;

    add-int/lit8 v0, v0, 0x20

    new-array v0, v0, [[S

    sput-object v0, Lcom/dchoc/spriteobject/DavinciUtilities;->smTextureCoordinate:[[S

    new-array v0, v3, [[I

    sput-object v0, Lcom/dchoc/spriteobject/DavinciUtilities;->smTextureIndexes:[[I

    sput v1, Lcom/dchoc/spriteobject/DavinciUtilities;->smTextureCounter:I

    new-array v0, v3, [B

    sput-object v0, Lcom/dchoc/spriteobject/DavinciUtilities;->smBundleType:[B

    move v0, v1

    :goto_0
    if-ge v0, v3, :cond_0

    sget-object v2, Lcom/dchoc/spriteobject/DavinciUtilities;->smBundleType:[B

    aput-byte v1, v2, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    const v2, 0x14904

    :try_start_0
    invoke-static {v2}, Lcom/dchoc/toolkit/Toolkit;->getResourceByteArray(I)Lcom/dchoc/toolkit/DChocByteArray;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    move-result-object v0

    :goto_1
    invoke-virtual {v0}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v4

    new-array v2, v3, [I

    sput-object v2, Lcom/dchoc/spriteobject/DavinciUtilities;->smBundleVersions:[I

    move v2, v1

    :goto_2
    if-ge v2, v4, :cond_1

    invoke-virtual {v0}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v5

    invoke-virtual {v0}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v6

    invoke-virtual {v0}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    sget-object v7, Lcom/dchoc/spriteobject/DavinciUtilities;->smBundleVersions:[I

    aput v6, v7, v5

    sget-object v6, Lcom/dchoc/spriteobject/DavinciUtilities;->smBundleVersions:[I

    const v7, 0xf4242

    aput v7, v6, v5

    sget-object v6, Lcom/dchoc/spriteobject/DavinciUtilities;->smBundleType:[B

    aput-byte v8, v6, v5

    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    :cond_1
    move v0, v1

    :goto_3
    if-ge v0, v3, :cond_6

    :try_start_1
    sget-object v1, Lcom/dchoc/spriteobject/DavinciUtilities;->smBundleType:[B

    aget-byte v1, v1, v0

    if-nez v1, :cond_3

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "bundle_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "0"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_4
    invoke-static {v1}, Lcom/dchoc/toolkit/Toolkit;->getResourceByteArray(Ljava/lang/String;)Lcom/dchoc/toolkit/DChocByteArray;

    move-result-object v1

    if-nez v1, :cond_4

    :cond_2
    :goto_5
    add-int/lit8 v0, v0, 0x1

    goto :goto_3

    :cond_3
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Lcom/dchoc/spriteobject/ServerBundle;->SERVER_FILES_LOCALPATH_PREFIX:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "bundle_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "--"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lcom/dchoc/spriteobject/DavinciUtilities;->smBundleVersions:[I

    aget v2, v2, v0

    invoke-static {v2}, Lcom/dchoc/spriteobject/DavinciUtilities;->getVersionText(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "--"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "0"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_4

    :cond_4
    if-nez v0, :cond_5

    invoke-interface {v1}, Lcom/dchoc/toolkit/IByteArray;->readInt()I

    invoke-interface {v1}, Lcom/dchoc/toolkit/IByteArray;->readShort()S

    invoke-interface {v1}, Lcom/dchoc/toolkit/IByteArray;->readShort()S

    :cond_5
    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/dchoc/spriteobject/DavinciUtilities;->readTextureBundleData(Lcom/dchoc/toolkit/IByteArray;Z)I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_2

    sget-object v2, Lcom/dchoc/spriteobject/DavinciUtilities;->smBundleStates:[I

    const/4 v4, 0x1

    aput v4, v2, v1
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_2

    goto :goto_5

    :catch_0
    move-exception v1

    goto :goto_5

    :catch_1
    move-exception v2

    goto/16 :goto_1

    :cond_6
    return-void

    :catch_2
    move-exception v1

    goto :goto_5
.end method

.method public static transformBuffer([IIII)V
    .locals 8

    const/4 v1, 0x0

    if-nez p3, :cond_1

    :cond_0
    return-void

    :cond_1
    and-int/lit8 v0, p3, 0x3

    const/4 v2, 0x3

    if-ne v0, v2, :cond_2

    mul-int v0, p1, p2

    shr-int/lit8 v3, v0, 0x1

    add-int/lit8 v0, v0, -0x1

    move v2, v1

    :goto_0
    if-lt v0, v3, :cond_0

    aget v4, p0, v0

    add-int/lit8 v1, v0, -0x1

    aget v5, p0, v2

    aput v5, p0, v0

    add-int/lit8 v0, v2, 0x1

    aput v4, p0, v2

    move v2, v0

    move v0, v1

    goto :goto_0

    :cond_2
    and-int/lit8 v0, p3, 0x1

    if-eqz v0, :cond_4

    shr-int/lit8 v3, p1, 0x1

    :goto_1
    add-int/lit8 p2, p2, -0x1

    if-ltz p2, :cond_0

    add-int v0, v1, p1

    add-int/lit8 v0, v0, -0x1

    add-int v4, v1, v3

    :goto_2
    if-ge v1, v4, :cond_3

    aget v5, p0, v1

    add-int/lit8 v2, v1, 0x1

    aget v6, p0, v0

    aput v6, p0, v1

    add-int/lit8 v1, v0, -0x1

    aput v5, p0, v0

    move v0, v1

    move v1, v2

    goto :goto_2

    :cond_3
    sub-int v0, p1, v3

    add-int/2addr v1, v0

    goto :goto_1

    :cond_4
    add-int/lit8 v0, p2, -0x1

    mul-int v3, v0, p1

    shr-int/lit8 v0, p2, 0x1

    mul-int v4, v0, p1

    move v2, p1

    :cond_5
    add-int/lit8 v2, v2, -0x1

    if-ltz v2, :cond_0

    add-int v0, v3, v2

    add-int v5, v2, v4

    move v1, v2

    :goto_3
    if-ge v1, v5, :cond_5

    aget v6, p0, v1

    aget v7, p0, v0

    aput v7, p0, v1

    aput v6, p0, v0

    add-int/2addr v1, p1

    sub-int/2addr v0, p1

    goto :goto_3
.end method
