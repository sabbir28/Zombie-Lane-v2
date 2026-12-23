.class public Lcom/dchoc/spriteobject/TimelineChannel;
.super Ljava/lang/Object;


# static fields
.field private static final INT_ARRAY_SIZE_0:[I

.field private static final MODE_CONSTANT:I = 0x1

.field private static final MODE_LINEAR:I = 0x0

.field private static final MODE_QUAD_IN:I = 0x2

.field private static final MODE_QUAD_IN_AND_OUT:I = 0x4

.field private static final MODE_QUAD_OUT:I = 0x3

.field public static final TIMELINE_COLOR_MODIFICATION:I = 0x0

.field public static final TIMELINE_POS_ROTATION:I = 0x5

.field public static final TIMELINE_POS_SCALE_HEIGHT:I = 0x4

.field public static final TIMELINE_POS_SCALE_WIDTH:I = 0x3

.field public static final TIMELINE_POS_X:I = 0x1

.field public static final TIMELINE_POS_Y:I = 0x2

.field public static final TIMELINE_TYPE_COUNT:I = 0x6


# instance fields
.field private mDuration:I

.field private mMode:[I

.field private mTime:[I

.field private mType:I

.field private mValue:[I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x0

    new-array v0, v0, [I

    sput-object v0, Lcom/dchoc/spriteobject/TimelineChannel;->INT_ARRAY_SIZE_0:[I

    return-void
.end method

.method public constructor <init>(II)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/dchoc/spriteobject/TimelineChannel;->mType:I

    iput p2, p0, Lcom/dchoc/spriteobject/TimelineChannel;->mDuration:I

    return-void
.end method

.method private easeInOutQuad(IIII)I
    .locals 3

    shl-int/lit8 v0, p3, 0x1

    if-ge v0, p4, :cond_0

    sub-int v1, p2, p1

    shr-int/lit8 v1, v1, 0x1

    mul-int/2addr v0, v0

    div-int/2addr v0, p4

    mul-int/2addr v0, v1

    div-int/2addr v0, p4

    add-int/2addr v0, p1

    :goto_0
    return v0

    :cond_0
    sub-int/2addr v0, p4

    sub-int v1, p2, p1

    shr-int/lit8 v1, v1, 0x1

    neg-int v1, v1

    shl-int/lit8 v2, p4, 0x1

    sub-int v2, v0, v2

    mul-int/2addr v0, v2

    div-int/2addr v0, p4

    sub-int/2addr v0, p4

    mul-int/2addr v0, v1

    div-int/2addr v0, p4

    add-int/2addr v0, p1

    goto :goto_0
.end method

.method private easeInQuad(IIII)I
    .locals 2

    sub-int v0, p2, p1

    mul-int v1, p3, p3

    div-int/2addr v1, p4

    mul-int/2addr v0, v1

    div-int/2addr v0, p4

    add-int/2addr v0, p1

    return v0
.end method

.method private easeOutQuad(IIII)I
    .locals 2

    sub-int v0, p2, p1

    neg-int v0, v0

    mul-int/2addr v0, p3

    div-int/2addr v0, p4

    shl-int/lit8 v1, p4, 0x1

    sub-int v1, p3, v1

    mul-int/2addr v0, v1

    div-int/2addr v0, p4

    add-int/2addr v0, p1

    return v0
.end method

.method private getIndexInTime(I)I
    .locals 2

    iget-object v0, p0, Lcom/dchoc/spriteobject/TimelineChannel;->mTime:[I

    array-length v0, v0

    :cond_0
    add-int/lit8 v0, v0, -0x1

    if-ltz v0, :cond_1

    iget-object v1, p0, Lcom/dchoc/spriteobject/TimelineChannel;->mTime:[I

    aget v1, v1, v0

    if-lt p1, v1, :cond_0

    :goto_0
    return v0

    :cond_1
    const/4 v0, -0x1

    goto :goto_0
.end method

.method private getNeutralValue()I
    .locals 2

    iget v0, p0, Lcom/dchoc/spriteobject/TimelineChannel;->mType:I

    if-nez v0, :cond_0

    const v0, -0x7f7f80

    :goto_0
    return v0

    :cond_0
    iget v0, p0, Lcom/dchoc/spriteobject/TimelineChannel;->mType:I

    const/4 v1, 0x3

    if-eq v0, v1, :cond_1

    iget v0, p0, Lcom/dchoc/spriteobject/TimelineChannel;->mType:I

    const/4 v1, 0x4

    if-ne v0, v1, :cond_2

    :cond_1
    const/16 v0, 0x400

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    goto :goto_0
.end method


# virtual methods
.method public getEventCount()I
    .locals 1

    iget-object v0, p0, Lcom/dchoc/spriteobject/TimelineChannel;->mTime:[I

    array-length v0, v0

    return v0
.end method

.method public getValue(IZ)I
    .locals 8

    const/4 v2, -0x1

    iget-object v0, p0, Lcom/dchoc/spriteobject/TimelineChannel;->mTime:[I

    array-length v0, v0

    if-nez v0, :cond_0

    invoke-direct {p0}, Lcom/dchoc/spriteobject/TimelineChannel;->getNeutralValue()I

    move-result v0

    :goto_0
    return v0

    :cond_0
    invoke-direct {p0, p1}, Lcom/dchoc/spriteobject/TimelineChannel;->getIndexInTime(I)I

    move-result v3

    if-ne v3, v2, :cond_1

    move v0, v2

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/dchoc/spriteobject/TimelineChannel;->mMode:[I

    aget v0, v0, v3

    const/4 v1, 0x1

    if-ne v0, v1, :cond_2

    iget-object v0, p0, Lcom/dchoc/spriteobject/TimelineChannel;->mValue:[I

    aget v0, v0, v3

    goto :goto_0

    :cond_2
    iget-object v0, p0, Lcom/dchoc/spriteobject/TimelineChannel;->mTime:[I

    aget v0, v0, v3

    sub-int v4, p1, v0

    add-int/lit8 v0, v3, 0x1

    iget-object v1, p0, Lcom/dchoc/spriteobject/TimelineChannel;->mTime:[I

    array-length v1, v1

    if-ne v0, v1, :cond_4

    if-eqz p2, :cond_3

    const/4 v0, 0x0

    iget v1, p0, Lcom/dchoc/spriteobject/TimelineChannel;->mDuration:I

    iget-object v5, p0, Lcom/dchoc/spriteobject/TimelineChannel;->mTime:[I

    aget v5, v5, v3

    sub-int/2addr v1, v5

    :goto_1
    iget-object v5, p0, Lcom/dchoc/spriteobject/TimelineChannel;->mValue:[I

    aget v5, v5, v3

    iget-object v6, p0, Lcom/dchoc/spriteobject/TimelineChannel;->mValue:[I

    aget v0, v6, v0

    iget-object v6, p0, Lcom/dchoc/spriteobject/TimelineChannel;->mMode:[I

    aget v6, v6, v3

    if-nez v6, :cond_6

    iget v2, p0, Lcom/dchoc/spriteobject/TimelineChannel;->mType:I

    if-nez v2, :cond_5

    invoke-static {v5, v0, v4, v1}, Lcom/dchoc/spriteobject/DavinciUtilities;->interpolateColor(IIII)I

    move-result v0

    goto :goto_0

    :cond_3
    iget-object v0, p0, Lcom/dchoc/spriteobject/TimelineChannel;->mValue:[I

    aget v0, v0, v3

    goto :goto_0

    :cond_4
    iget-object v1, p0, Lcom/dchoc/spriteobject/TimelineChannel;->mTime:[I

    aget v1, v1, v0

    iget-object v5, p0, Lcom/dchoc/spriteobject/TimelineChannel;->mTime:[I

    aget v5, v5, v3

    sub-int/2addr v1, v5

    goto :goto_1

    :cond_5
    invoke-static {v5, v0, v4, v1}, Lcom/dchoc/spriteobject/DavinciUtilities;->interpolateValue(IIII)I

    move-result v0

    goto :goto_0

    :cond_6
    iget-object v6, p0, Lcom/dchoc/spriteobject/TimelineChannel;->mMode:[I

    aget v6, v6, v3

    const/4 v7, 0x2

    if-ne v6, v7, :cond_8

    iget v2, p0, Lcom/dchoc/spriteobject/TimelineChannel;->mType:I

    if-nez v2, :cond_7

    ushr-int/lit8 v2, v5, 0x18

    ushr-int/lit8 v3, v0, 0x18

    invoke-direct {p0, v2, v3, v4, v1}, Lcom/dchoc/spriteobject/TimelineChannel;->easeInQuad(IIII)I

    move-result v2

    shr-int/lit8 v3, v5, 0x10

    and-int/lit16 v3, v3, 0xff

    shr-int/lit8 v6, v0, 0x10

    and-int/lit16 v6, v6, 0xff

    invoke-direct {p0, v3, v6, v4, v1}, Lcom/dchoc/spriteobject/TimelineChannel;->easeInQuad(IIII)I

    move-result v3

    shr-int/lit8 v6, v5, 0x8

    and-int/lit16 v6, v6, 0xff

    shr-int/lit8 v7, v0, 0x8

    and-int/lit16 v7, v7, 0xff

    invoke-direct {p0, v6, v7, v4, v1}, Lcom/dchoc/spriteobject/TimelineChannel;->easeInQuad(IIII)I

    move-result v6

    and-int/lit16 v5, v5, 0xff

    and-int/lit16 v0, v0, 0xff

    invoke-direct {p0, v5, v0, v4, v1}, Lcom/dchoc/spriteobject/TimelineChannel;->easeInQuad(IIII)I

    move-result v0

    shl-int/lit8 v1, v2, 0x18

    shl-int/lit8 v2, v3, 0x10

    or-int/2addr v1, v2

    shl-int/lit8 v2, v6, 0x8

    or-int/2addr v1, v2

    or-int/2addr v0, v1

    goto/16 :goto_0

    :cond_7
    invoke-direct {p0, v5, v0, v4, v1}, Lcom/dchoc/spriteobject/TimelineChannel;->easeInQuad(IIII)I

    move-result v0

    goto/16 :goto_0

    :cond_8
    iget-object v6, p0, Lcom/dchoc/spriteobject/TimelineChannel;->mMode:[I

    aget v6, v6, v3

    const/4 v7, 0x3

    if-ne v6, v7, :cond_a

    iget v2, p0, Lcom/dchoc/spriteobject/TimelineChannel;->mType:I

    if-nez v2, :cond_9

    ushr-int/lit8 v2, v5, 0x18

    ushr-int/lit8 v3, v0, 0x18

    invoke-direct {p0, v2, v3, v4, v1}, Lcom/dchoc/spriteobject/TimelineChannel;->easeOutQuad(IIII)I

    move-result v2

    shr-int/lit8 v3, v5, 0x10

    and-int/lit16 v3, v3, 0xff

    shr-int/lit8 v6, v0, 0x10

    and-int/lit16 v6, v6, 0xff

    invoke-direct {p0, v3, v6, v4, v1}, Lcom/dchoc/spriteobject/TimelineChannel;->easeOutQuad(IIII)I

    move-result v3

    shr-int/lit8 v6, v5, 0x8

    and-int/lit16 v6, v6, 0xff

    shr-int/lit8 v7, v0, 0x8

    and-int/lit16 v7, v7, 0xff

    invoke-direct {p0, v6, v7, v4, v1}, Lcom/dchoc/spriteobject/TimelineChannel;->easeOutQuad(IIII)I

    move-result v6

    and-int/lit16 v5, v5, 0xff

    and-int/lit16 v0, v0, 0xff

    invoke-direct {p0, v5, v0, v4, v1}, Lcom/dchoc/spriteobject/TimelineChannel;->easeOutQuad(IIII)I

    move-result v0

    shl-int/lit8 v1, v2, 0x18

    shl-int/lit8 v2, v3, 0x10

    or-int/2addr v1, v2

    shl-int/lit8 v2, v6, 0x8

    or-int/2addr v1, v2

    or-int/2addr v0, v1

    goto/16 :goto_0

    :cond_9
    invoke-direct {p0, v5, v0, v4, v1}, Lcom/dchoc/spriteobject/TimelineChannel;->easeOutQuad(IIII)I

    move-result v0

    goto/16 :goto_0

    :cond_a
    iget-object v6, p0, Lcom/dchoc/spriteobject/TimelineChannel;->mMode:[I

    aget v3, v6, v3

    const/4 v6, 0x4

    if-ne v3, v6, :cond_c

    iget v2, p0, Lcom/dchoc/spriteobject/TimelineChannel;->mType:I

    if-nez v2, :cond_b

    ushr-int/lit8 v2, v5, 0x18

    ushr-int/lit8 v3, v0, 0x18

    invoke-direct {p0, v2, v3, v4, v1}, Lcom/dchoc/spriteobject/TimelineChannel;->easeInOutQuad(IIII)I

    move-result v2

    shr-int/lit8 v3, v5, 0x10

    and-int/lit16 v3, v3, 0xff

    shr-int/lit8 v6, v0, 0x10

    and-int/lit16 v6, v6, 0xff

    invoke-direct {p0, v3, v6, v4, v1}, Lcom/dchoc/spriteobject/TimelineChannel;->easeInOutQuad(IIII)I

    move-result v3

    shr-int/lit8 v6, v5, 0x8

    and-int/lit16 v6, v6, 0xff

    shr-int/lit8 v7, v0, 0x8

    and-int/lit16 v7, v7, 0xff

    invoke-direct {p0, v6, v7, v4, v1}, Lcom/dchoc/spriteobject/TimelineChannel;->easeInOutQuad(IIII)I

    move-result v6

    and-int/lit16 v5, v5, 0xff

    and-int/lit16 v0, v0, 0xff

    invoke-direct {p0, v5, v0, v4, v1}, Lcom/dchoc/spriteobject/TimelineChannel;->easeInOutQuad(IIII)I

    move-result v0

    shl-int/lit8 v1, v2, 0x18

    shl-int/lit8 v2, v3, 0x10

    or-int/2addr v1, v2

    shl-int/lit8 v2, v6, 0x8

    or-int/2addr v1, v2

    or-int/2addr v0, v1

    goto/16 :goto_0

    :cond_b
    invoke-direct {p0, v5, v0, v4, v1}, Lcom/dchoc/spriteobject/TimelineChannel;->easeInOutQuad(IIII)I

    move-result v0

    goto/16 :goto_0

    :cond_c
    move v0, v2

    goto/16 :goto_0
.end method

.method public load(Lcom/dchoc/toolkit/IByteArray;Z)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-interface {p1}, Lcom/dchoc/toolkit/IByteArray;->readUnsignedByte()I

    move-result v2

    if-nez v2, :cond_2

    sget-object v0, Lcom/dchoc/spriteobject/TimelineChannel;->INT_ARRAY_SIZE_0:[I

    iput-object v0, p0, Lcom/dchoc/spriteobject/TimelineChannel;->mValue:[I

    sget-object v0, Lcom/dchoc/spriteobject/TimelineChannel;->INT_ARRAY_SIZE_0:[I

    iput-object v0, p0, Lcom/dchoc/spriteobject/TimelineChannel;->mTime:[I

    sget-object v0, Lcom/dchoc/spriteobject/TimelineChannel;->INT_ARRAY_SIZE_0:[I

    iput-object v0, p0, Lcom/dchoc/spriteobject/TimelineChannel;->mMode:[I

    :goto_0
    const/4 v0, 0x0

    move v1, v0

    :goto_1
    if-ge v1, v2, :cond_7

    invoke-interface {p1}, Lcom/dchoc/toolkit/IByteArray;->readInt()I

    move-result v0

    iget-object v3, p0, Lcom/dchoc/spriteobject/TimelineChannel;->mTime:[I

    aput v0, v3, v1

    iget-object v0, p0, Lcom/dchoc/spriteobject/TimelineChannel;->mMode:[I

    invoke-interface {p1}, Lcom/dchoc/toolkit/IByteArray;->readUnsignedByte()I

    move-result v3

    aput v3, v0, v1

    const/4 v0, -0x1

    iget v3, p0, Lcom/dchoc/spriteobject/TimelineChannel;->mType:I

    if-eqz v3, :cond_0

    iget v3, p0, Lcom/dchoc/spriteobject/TimelineChannel;->mType:I

    const/4 v4, 0x3

    if-eq v3, v4, :cond_0

    iget v3, p0, Lcom/dchoc/spriteobject/TimelineChannel;->mType:I

    const/4 v4, 0x4

    if-ne v3, v4, :cond_3

    :cond_0
    invoke-interface {p1}, Lcom/dchoc/toolkit/IByteArray;->readInt()I

    move-result v0

    :cond_1
    :goto_2
    iget-object v3, p0, Lcom/dchoc/spriteobject/TimelineChannel;->mValue:[I

    aput v0, v3, v1

    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_1

    :cond_2
    new-array v0, v2, [I

    iput-object v0, p0, Lcom/dchoc/spriteobject/TimelineChannel;->mValue:[I

    new-array v0, v2, [I

    iput-object v0, p0, Lcom/dchoc/spriteobject/TimelineChannel;->mTime:[I

    new-array v0, v2, [I

    iput-object v0, p0, Lcom/dchoc/spriteobject/TimelineChannel;->mMode:[I

    goto :goto_0

    :cond_3
    iget v3, p0, Lcom/dchoc/spriteobject/TimelineChannel;->mType:I

    const/4 v4, 0x1

    if-eq v3, v4, :cond_4

    iget v3, p0, Lcom/dchoc/spriteobject/TimelineChannel;->mType:I

    const/4 v4, 0x2

    if-ne v3, v4, :cond_6

    :cond_4
    if-eqz p2, :cond_5

    invoke-interface {p1}, Lcom/dchoc/toolkit/IByteArray;->readByte()B

    move-result v0

    goto :goto_2

    :cond_5
    invoke-interface {p1}, Lcom/dchoc/toolkit/IByteArray;->readShort()S

    move-result v0

    goto :goto_2

    :cond_6
    iget v3, p0, Lcom/dchoc/spriteobject/TimelineChannel;->mType:I

    const/4 v4, 0x5

    if-ne v3, v4, :cond_1

    invoke-interface {p1}, Lcom/dchoc/toolkit/IByteArray;->readInt()I

    move-result v0

    shl-int/lit8 v0, v0, 0x0

    goto :goto_2

    :cond_7
    return-void
.end method
