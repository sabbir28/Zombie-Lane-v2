.class public Lcom/dchoc/toolkit/MathUtils;
.super Ljava/lang/Object;


# static fields
.field public static final ANGLE_ACCURACY:I = 0x8

.field public static final SIN_ACCURACY:I = 0xf

.field private static randSeed:I

.field private static smSinTable:[I


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static final cos(I)I
    .locals 1

    add-int/lit16 v0, p0, 0x4000

    invoke-static {v0}, Lcom/dchoc/toolkit/MathUtils;->sin(I)I

    move-result v0

    return v0
.end method

.method private static precalcSinTable()V
    .locals 6

    const v2, 0x8000

    const/16 v5, 0x100

    const/4 v0, 0x0

    new-array v1, v5, [I

    sput-object v1, Lcom/dchoc/toolkit/MathUtils;->smSinTable:[I

    move v1, v0

    move v4, v0

    move v0, v2

    :goto_0
    const/16 v3, 0x40

    if-ge v1, v3, :cond_0

    sget-object v3, Lcom/dchoc/toolkit/MathUtils;->smSinTable:[I

    aput v4, v3, v1

    mul-int/lit16 v3, v4, 0x324

    shr-int/lit8 v3, v3, 0xf

    sub-int v3, v0, v3

    mul-int/lit16 v0, v3, 0x324

    shr-int/lit8 v0, v0, 0xf

    add-int/2addr v4, v0

    add-int/lit8 v0, v1, 0x1

    move v1, v0

    move v0, v3

    goto :goto_0

    :cond_0
    sget-object v3, Lcom/dchoc/toolkit/MathUtils;->smSinTable:[I

    add-int/lit8 v0, v1, 0x1

    aput v2, v3, v1

    :goto_1
    const/16 v1, 0x80

    if-gt v0, v1, :cond_1

    sget-object v1, Lcom/dchoc/toolkit/MathUtils;->smSinTable:[I

    sget-object v2, Lcom/dchoc/toolkit/MathUtils;->smSinTable:[I

    add-int/lit8 v3, v0, -0x40

    rsub-int/lit8 v3, v3, 0x40

    aget v2, v2, v3

    aput v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_1
    :goto_2
    if-ge v0, v5, :cond_2

    sget-object v1, Lcom/dchoc/toolkit/MathUtils;->smSinTable:[I

    sget-object v2, Lcom/dchoc/toolkit/MathUtils;->smSinTable:[I

    add-int/lit8 v3, v0, -0x80

    aget v2, v2, v3

    neg-int v2, v2

    aput v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    :cond_2
    return-void
.end method

.method public static final random()I
    .locals 2

    sget v0, Lcom/dchoc/toolkit/MathUtils;->randSeed:I

    const v1, 0x41c64e6d

    mul-int/2addr v0, v1

    add-int/lit16 v0, v0, 0x3039

    sput v0, Lcom/dchoc/toolkit/MathUtils;->randSeed:I

    return v0
.end method

.method public static final random(I)I
    .locals 1

    invoke-static {}, Lcom/dchoc/toolkit/MathUtils;->random()I

    move-result v0

    ushr-int/lit8 v0, v0, 0xf

    mul-int/2addr v0, p0

    ushr-int/lit8 v0, v0, 0x11

    return v0
.end method

.method public static final randomBoolean()Z
    .locals 1

    invoke-static {}, Lcom/dchoc/toolkit/MathUtils;->random()I

    move-result v0

    if-lez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public static setSeed(I)V
    .locals 0

    sput p0, Lcom/dchoc/toolkit/MathUtils;->randSeed:I

    return-void
.end method

.method public static final sin(I)I
    .locals 4

    sget-object v0, Lcom/dchoc/toolkit/MathUtils;->smSinTable:[I

    if-nez v0, :cond_0

    invoke-static {}, Lcom/dchoc/toolkit/MathUtils;->precalcSinTable()V

    :cond_0
    and-int/lit16 v0, p0, 0xff

    shr-int/lit8 v1, p0, 0x8

    sget-object v2, Lcom/dchoc/toolkit/MathUtils;->smSinTable:[I

    add-int/lit8 v3, v1, 0x1

    and-int/lit16 v3, v3, 0xff

    aget v2, v2, v3

    mul-int/2addr v2, v0

    sget-object v3, Lcom/dchoc/toolkit/MathUtils;->smSinTable:[I

    and-int/lit16 v1, v1, 0xff

    aget v1, v3, v1

    rsub-int v0, v0, 0x100

    mul-int/2addr v0, v1

    add-int/2addr v0, v2

    shr-int/lit8 v0, v0, 0x8

    return v0
.end method
