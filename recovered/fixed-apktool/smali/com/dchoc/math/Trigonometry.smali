.class public Lcom/dchoc/math/Trigonometry;
.super Ljava/lang/Object;


# static fields
.field private static final PI:D = 3.141592653589793

.field private static final PIO2:D = 1.5707963267948966

.field private static final p0:D = 896.7859740366387

.field private static final p1:D = 1780.406316433197

.field private static final p2:D = 1153.029351540485

.field private static final p3:D = 268.42548195503974

.field private static final p4:D = 16.15364129822302

.field private static final q0:D = 896.7859740366387

.field private static final q1:D = 2079.33497444541

.field private static final q2:D = 1666.7838148816338

.field private static final q3:D = 536.2653740312153

.field private static final q4:D = 58.95697050844462

.field private static final sq2m1:D = 0.41421356237309503

.field private static final sq2p1:D = 2.414213562373095


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static acos(D)D
    .locals 4

    const-wide v0, 0x3ff921fb54442d18L    # 1.5707963267948966

    invoke-static {p0, p1}, Lcom/dchoc/math/Trigonometry;->asin(D)D

    move-result-wide v2

    sub-double/2addr v0, v2

    return-wide v0
.end method

.method public static asin(D)D
    .locals 5

    const/4 v0, 0x0

    const-wide/16 v1, 0x0

    cmpg-double v1, p0, v1

    if-gez v1, :cond_0

    neg-double p0, p0

    const/4 v0, 0x1

    :cond_0
    const-wide/high16 v1, 0x3ff0000000000000L    # 1.0

    mul-double v3, p0, p0

    sub-double/2addr v1, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v1

    const-wide v3, 0x3fe6666666666666L    # 0.7

    cmpl-double v3, p0, v3

    if-lez v3, :cond_1

    const-wide v3, 0x3ff921fb54442d18L    # 1.5707963267948966

    div-double/2addr v1, p0

    invoke-static {v1, v2}, Lcom/dchoc/math/Trigonometry;->atan(D)D

    move-result-wide v1

    sub-double v1, v3, v1

    :goto_0
    if-lez v0, :cond_2

    neg-double v0, v1

    :goto_1
    return-wide v0

    :cond_1
    div-double v1, p0, v1

    invoke-static {v1, v2}, Lcom/dchoc/math/Trigonometry;->atan(D)D

    move-result-wide v1

    goto :goto_0

    :cond_2
    move-wide v0, v1

    goto :goto_1
.end method

.method public static atan(D)D
    .locals 2

    const-wide/16 v0, 0x0

    cmpl-double v0, p0, v0

    if-lez v0, :cond_0

    invoke-static {p0, p1}, Lcom/dchoc/math/Trigonometry;->msatan(D)D

    move-result-wide v0

    :goto_0
    return-wide v0

    :cond_0
    neg-double v0, p0

    invoke-static {v0, v1}, Lcom/dchoc/math/Trigonometry;->msatan(D)D

    move-result-wide v0

    neg-double v0, v0

    goto :goto_0
.end method

.method public static atan2(DD)D
    .locals 7

    const-wide v5, 0x400921fb54442d18L    # Math.PI

    const-wide/16 v3, 0x0

    add-double v0, p0, p2

    cmpl-double v0, v0, p0

    if-nez v0, :cond_2

    cmpl-double v0, p0, v3

    if-ltz v0, :cond_1

    const-wide v0, 0x3ff921fb54442d18L    # 1.5707963267948966

    :cond_0
    :goto_0
    return-wide v0

    :cond_1
    const-wide v0, -0x4006de04abbbd2e8L    # -1.5707963267948966

    goto :goto_0

    :cond_2
    div-double v0, p0, p2

    invoke-static {v0, v1}, Lcom/dchoc/math/Trigonometry;->atan(D)D

    move-result-wide v0

    cmpg-double v2, p2, v3

    if-gez v2, :cond_0

    cmpg-double v2, v0, v3

    if-gtz v2, :cond_3

    add-double/2addr v0, v5

    goto :goto_0

    :cond_3
    sub-double/2addr v0, v5

    goto :goto_0
.end method

.method public static degreesToRadians(F)F
    .locals 4

    float-to-double v0, p0

    const-wide v2, 0x3f91df46a2529d39L    # 0.017453292519943295

    mul-double/2addr v0, v2

    double-to-float v0, v0

    return v0
.end method

.method private static msatan(D)D
    .locals 6

    const-wide/high16 v4, 0x3ff0000000000000L    # 1.0

    const-wide v0, 0x3fda827999fcef32L    # 0.41421356237309503

    cmpg-double v0, p0, v0

    if-gez v0, :cond_0

    invoke-static {p0, p1}, Lcom/dchoc/math/Trigonometry;->mxatan(D)D

    move-result-wide v0

    :goto_0
    return-wide v0

    :cond_0
    const-wide v0, 0x4003504f333f9de6L    # 2.414213562373095

    cmpl-double v0, p0, v0

    if-lez v0, :cond_1

    const-wide v0, 0x3ff921fb54442d18L    # 1.5707963267948966

    div-double v2, v4, p0

    invoke-static {v2, v3}, Lcom/dchoc/math/Trigonometry;->mxatan(D)D

    move-result-wide v2

    sub-double/2addr v0, v2

    goto :goto_0

    :cond_1
    const-wide v0, 0x3fe921fb54442d18L    # 0.7853981633974483

    sub-double v2, p0, v4

    add-double/2addr v4, p0

    div-double/2addr v2, v4

    invoke-static {v2, v3}, Lcom/dchoc/math/Trigonometry;->mxatan(D)D

    move-result-wide v2

    add-double/2addr v0, v2

    goto :goto_0
.end method

.method private static mxatan(D)D
    .locals 10

    const-wide v8, 0x408c0649acc176f2L    # 896.7859740366387

    mul-double v0, p0, p0

    const-wide v2, 0x40302755093f2ed0L    # 16.15364129822302

    mul-double/2addr v2, v0

    const-wide v4, 0x4070c6cec62a9ef1L    # 268.42548195503974

    add-double/2addr v2, v4

    mul-double/2addr v2, v0

    const-wide v4, 0x4092041e0e5489e2L    # 1153.029351540485

    add-double/2addr v2, v4

    mul-double/2addr v2, v0

    const-wide v4, 0x409bd1a0116a41a2L    # 1780.406316433197

    add-double/2addr v2, v4

    mul-double/2addr v2, v0

    add-double/2addr v2, v8

    const-wide v4, 0x404d7a7e027680c9L    # 58.95697050844462

    add-double/2addr v4, v0

    mul-double/2addr v4, v0

    const-wide v6, 0x4080c21f7c6b8a38L    # 536.2653740312153

    add-double/2addr v4, v6

    mul-double/2addr v4, v0

    const-wide v6, 0x409a0b22a05e4af1L    # 1666.7838148816338

    add-double/2addr v4, v6

    mul-double/2addr v4, v0

    const-wide v6, 0x40a03eab81c54010L    # 2079.33497444541

    add-double/2addr v4, v6

    mul-double/2addr v0, v4

    add-double/2addr v0, v8

    div-double v0, v2, v0

    mul-double/2addr v0, p0

    return-wide v0
.end method

.method public static radiansToDegrees(F)F
    .locals 4

    float-to-double v0, p0

    const-wide v2, 0x404ca5dc1a63c1f8L    # 57.29577951308232

    mul-double/2addr v0, v2

    double-to-float v0, v0

    return v0
.end method
