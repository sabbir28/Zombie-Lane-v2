.class public final Lcom/flurry/org/codehaus/jackson/io/NumberOutput;
.super Ljava/lang/Object;
.source "NumberOutput.java"


# static fields
.field private static BILLION:I

.field static final FULL_TRIPLETS:[C

.field static final FULL_TRIPLETS_B:[B

.field static final LEADING_TRIPLETS:[C

.field private static MAX_INT_AS_LONG:J

.field private static MILLION:I

.field private static MIN_INT_AS_LONG:J

.field private static final NULL_CHAR:C

.field static final SMALLEST_LONG:Ljava/lang/String;

.field private static TEN_BILLION_L:J

.field private static THOUSAND_L:J

.field static final sSmallIntStrs:[Ljava/lang/String;

.field static final sSmallIntStrs2:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 13

    const v10, 0xf4240

    sput v10, Lcom/flurry/org/codehaus/jackson/io/NumberOutput;->MILLION:I

    const v10, 0x3b9aca00

    sput v10, Lcom/flurry/org/codehaus/jackson/io/NumberOutput;->BILLION:I

    const-wide v10, 0x2540be400L

    sput-wide v10, Lcom/flurry/org/codehaus/jackson/io/NumberOutput;->TEN_BILLION_L:J

    const-wide/16 v10, 0x3e8

    sput-wide v10, Lcom/flurry/org/codehaus/jackson/io/NumberOutput;->THOUSAND_L:J

    const-wide/32 v10, -0x80000000

    sput-wide v10, Lcom/flurry/org/codehaus/jackson/io/NumberOutput;->MIN_INT_AS_LONG:J

    const-wide/32 v10, 0x7fffffff

    sput-wide v10, Lcom/flurry/org/codehaus/jackson/io/NumberOutput;->MAX_INT_AS_LONG:J

    const-wide/high16 v10, -0x8000000000000000L

    invoke-static {v10, v11}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v10

    sput-object v10, Lcom/flurry/org/codehaus/jackson/io/NumberOutput;->SMALLEST_LONG:Ljava/lang/String;

    const/16 v10, 0xfa0

    new-array v10, v10, [C

    sput-object v10, Lcom/flurry/org/codehaus/jackson/io/NumberOutput;->LEADING_TRIPLETS:[C

    const/16 v10, 0xfa0

    new-array v10, v10, [C

    sput-object v10, Lcom/flurry/org/codehaus/jackson/io/NumberOutput;->FULL_TRIPLETS:[C

    const/4 v7, 0x0

    const/4 v4, 0x0

    :goto_0
    const/16 v10, 0xa

    if-ge v4, v10, :cond_4

    add-int/lit8 v10, v4, 0x30

    int-to-char v0, v10

    if-nez v4, :cond_0

    const/4 v8, 0x0

    :goto_1
    const/4 v5, 0x0

    :goto_2
    const/16 v10, 0xa

    if-ge v5, v10, :cond_3

    add-int/lit8 v10, v5, 0x30

    int-to-char v1, v10

    if-nez v4, :cond_1

    if-nez v5, :cond_1

    const/4 v9, 0x0

    :goto_3
    const/4 v6, 0x0

    :goto_4
    const/16 v10, 0xa

    if-ge v6, v10, :cond_2

    add-int/lit8 v10, v6, 0x30

    int-to-char v2, v10

    sget-object v10, Lcom/flurry/org/codehaus/jackson/io/NumberOutput;->LEADING_TRIPLETS:[C

    aput-char v8, v10, v7

    sget-object v10, Lcom/flurry/org/codehaus/jackson/io/NumberOutput;->LEADING_TRIPLETS:[C

    add-int/lit8 v11, v7, 0x1

    aput-char v9, v10, v11

    sget-object v10, Lcom/flurry/org/codehaus/jackson/io/NumberOutput;->LEADING_TRIPLETS:[C

    add-int/lit8 v11, v7, 0x2

    aput-char v2, v10, v11

    sget-object v10, Lcom/flurry/org/codehaus/jackson/io/NumberOutput;->FULL_TRIPLETS:[C

    aput-char v0, v10, v7

    sget-object v10, Lcom/flurry/org/codehaus/jackson/io/NumberOutput;->FULL_TRIPLETS:[C

    add-int/lit8 v11, v7, 0x1

    aput-char v1, v10, v11

    sget-object v10, Lcom/flurry/org/codehaus/jackson/io/NumberOutput;->FULL_TRIPLETS:[C

    add-int/lit8 v11, v7, 0x2

    aput-char v2, v10, v11

    add-int/lit8 v7, v7, 0x4

    add-int/lit8 v6, v6, 0x1

    goto :goto_4

    :cond_0
    move v8, v0

    goto :goto_1

    :cond_1
    move v9, v1

    goto :goto_3

    :cond_2
    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    :cond_3
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_4
    const/16 v10, 0xfa0

    new-array v10, v10, [B

    sput-object v10, Lcom/flurry/org/codehaus/jackson/io/NumberOutput;->FULL_TRIPLETS_B:[B

    const/4 v3, 0x0

    :goto_5
    const/16 v10, 0xfa0

    if-ge v3, v10, :cond_5

    sget-object v10, Lcom/flurry/org/codehaus/jackson/io/NumberOutput;->FULL_TRIPLETS_B:[B

    sget-object v11, Lcom/flurry/org/codehaus/jackson/io/NumberOutput;->FULL_TRIPLETS:[C

    aget-char v11, v11, v3

    int-to-byte v11, v11

    aput-byte v11, v10, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_5

    :cond_5
    const/16 v10, 0xb

    new-array v10, v10, [Ljava/lang/String;

    const/4 v11, 0x0

    const-string v12, "0"

    aput-object v12, v10, v11

    const/4 v11, 0x1

    const-string v12, "1"

    aput-object v12, v10, v11

    const/4 v11, 0x2

    const-string v12, "2"

    aput-object v12, v10, v11

    const/4 v11, 0x3

    const-string v12, "3"

    aput-object v12, v10, v11

    const/4 v11, 0x4

    const-string v12, "4"

    aput-object v12, v10, v11

    const/4 v11, 0x5

    const-string v12, "5"

    aput-object v12, v10, v11

    const/4 v11, 0x6

    const-string v12, "6"

    aput-object v12, v10, v11

    const/4 v11, 0x7

    const-string v12, "7"

    aput-object v12, v10, v11

    const/16 v11, 0x8

    const-string v12, "8"

    aput-object v12, v10, v11

    const/16 v11, 0x9

    const-string v12, "9"

    aput-object v12, v10, v11

    const/16 v11, 0xa

    const-string v12, "10"

    aput-object v12, v10, v11

    sput-object v10, Lcom/flurry/org/codehaus/jackson/io/NumberOutput;->sSmallIntStrs:[Ljava/lang/String;

    const/16 v10, 0xa

    new-array v10, v10, [Ljava/lang/String;

    const/4 v11, 0x0

    const-string v12, "-1"

    aput-object v12, v10, v11

    const/4 v11, 0x1

    const-string v12, "-2"

    aput-object v12, v10, v11

    const/4 v11, 0x2

    const-string v12, "-3"

    aput-object v12, v10, v11

    const/4 v11, 0x3

    const-string v12, "-4"

    aput-object v12, v10, v11

    const/4 v11, 0x4

    const-string v12, "-5"

    aput-object v12, v10, v11

    const/4 v11, 0x5

    const-string v12, "-6"

    aput-object v12, v10, v11

    const/4 v11, 0x6

    const-string v12, "-7"

    aput-object v12, v10, v11

    const/4 v11, 0x7

    const-string v12, "-8"

    aput-object v12, v10, v11

    const/16 v11, 0x8

    const-string v12, "-9"

    aput-object v12, v10, v11

    const/16 v11, 0x9

    const-string v12, "-10"

    aput-object v12, v10, v11

    sput-object v10, Lcom/flurry/org/codehaus/jackson/io/NumberOutput;->sSmallIntStrs2:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static calcLongStrLength(J)I
    .locals 7

    const/16 v2, 0xa

    sget-wide v0, Lcom/flurry/org/codehaus/jackson/io/NumberOutput;->TEN_BILLION_L:J

    :goto_0
    cmp-long v3, p0, v0

    if-ltz v3, :cond_0

    const/16 v3, 0x13

    if-ne v2, v3, :cond_1

    :cond_0
    return v2

    :cond_1
    add-int/lit8 v2, v2, 0x1

    const/4 v3, 0x3

    shl-long v3, v0, v3

    const/4 v5, 0x1

    shl-long v5, v0, v5

    add-long v0, v3, v5

    goto :goto_0
.end method

.method private static outputFullTriplet(I[BI)I
    .locals 4

    shl-int/lit8 v0, p0, 0x2

    add-int/lit8 v2, p2, 0x1

    sget-object v3, Lcom/flurry/org/codehaus/jackson/io/NumberOutput;->FULL_TRIPLETS_B:[B

    add-int/lit8 v1, v0, 0x1

    aget-byte v3, v3, v0

    aput-byte v3, p1, p2

    add-int/lit8 p2, v2, 0x1

    sget-object v3, Lcom/flurry/org/codehaus/jackson/io/NumberOutput;->FULL_TRIPLETS_B:[B

    add-int/lit8 v0, v1, 0x1

    aget-byte v3, v3, v1

    aput-byte v3, p1, v2

    add-int/lit8 v2, p2, 0x1

    sget-object v3, Lcom/flurry/org/codehaus/jackson/io/NumberOutput;->FULL_TRIPLETS_B:[B

    aget-byte v3, v3, v0

    aput-byte v3, p1, p2

    return v2
.end method

.method private static outputFullTriplet(I[CI)I
    .locals 4

    shl-int/lit8 v0, p0, 0x2

    add-int/lit8 v2, p2, 0x1

    sget-object v3, Lcom/flurry/org/codehaus/jackson/io/NumberOutput;->FULL_TRIPLETS:[C

    add-int/lit8 v1, v0, 0x1

    aget-char v3, v3, v0

    aput-char v3, p1, p2

    add-int/lit8 p2, v2, 0x1

    sget-object v3, Lcom/flurry/org/codehaus/jackson/io/NumberOutput;->FULL_TRIPLETS:[C

    add-int/lit8 v0, v1, 0x1

    aget-char v3, v3, v1

    aput-char v3, p1, v2

    add-int/lit8 v2, p2, 0x1

    sget-object v3, Lcom/flurry/org/codehaus/jackson/io/NumberOutput;->FULL_TRIPLETS:[C

    aget-char v3, v3, v0

    aput-char v3, p1, p2

    return v2
.end method

.method public static outputInt(I[BI)I
    .locals 7

    if-gez p0, :cond_1

    const/high16 v5, -0x80000000

    if-ne p0, v5, :cond_0

    int-to-long v5, p0

    invoke-static {v5, v6, p1, p2}, Lcom/flurry/org/codehaus/jackson/io/NumberOutput;->outputLong(J[BI)I

    move-result v5

    :goto_0
    return v5

    :cond_0
    add-int/lit8 v2, p2, 0x1

    const/16 v5, 0x2d

    aput-byte v5, p1, p2

    neg-int p0, p0

    move p2, v2

    :cond_1
    sget v5, Lcom/flurry/org/codehaus/jackson/io/NumberOutput;->MILLION:I

    if-ge p0, v5, :cond_4

    const/16 v5, 0x3e8

    if-ge p0, v5, :cond_3

    const/16 v5, 0xa

    if-ge p0, v5, :cond_2

    add-int/lit8 v2, p2, 0x1

    add-int/lit8 v5, p0, 0x30

    int-to-byte v5, v5

    aput-byte v5, p1, p2

    move p2, v2

    :goto_1
    move v5, p2

    goto :goto_0

    :cond_2
    invoke-static {p0, p1, p2}, Lcom/flurry/org/codehaus/jackson/io/NumberOutput;->outputLeadingTriplet(I[BI)I

    move-result p2

    goto :goto_1

    :cond_3
    div-int/lit16 v4, p0, 0x3e8

    mul-int/lit16 v5, v4, 0x3e8

    sub-int/2addr p0, v5

    invoke-static {v4, p1, p2}, Lcom/flurry/org/codehaus/jackson/io/NumberOutput;->outputLeadingTriplet(I[BI)I

    move-result p2

    invoke-static {p0, p1, p2}, Lcom/flurry/org/codehaus/jackson/io/NumberOutput;->outputFullTriplet(I[BI)I

    move-result p2

    goto :goto_1

    :cond_4
    sget v5, Lcom/flurry/org/codehaus/jackson/io/NumberOutput;->BILLION:I

    if-lt p0, v5, :cond_6

    const/4 v0, 0x1

    :goto_2
    if-eqz v0, :cond_5

    sget v5, Lcom/flurry/org/codehaus/jackson/io/NumberOutput;->BILLION:I

    sub-int/2addr p0, v5

    sget v5, Lcom/flurry/org/codehaus/jackson/io/NumberOutput;->BILLION:I

    if-lt p0, v5, :cond_7

    sget v5, Lcom/flurry/org/codehaus/jackson/io/NumberOutput;->BILLION:I

    sub-int/2addr p0, v5

    add-int/lit8 v2, p2, 0x1

    const/16 v5, 0x32

    aput-byte v5, p1, p2

    move p2, v2

    :cond_5
    :goto_3
    div-int/lit16 v1, p0, 0x3e8

    mul-int/lit16 v5, v1, 0x3e8

    sub-int v3, p0, v5

    move p0, v1

    div-int/lit16 v1, v1, 0x3e8

    mul-int/lit16 v5, v1, 0x3e8

    sub-int v4, p0, v5

    if-eqz v0, :cond_8

    invoke-static {v1, p1, p2}, Lcom/flurry/org/codehaus/jackson/io/NumberOutput;->outputFullTriplet(I[BI)I

    move-result p2

    :goto_4
    invoke-static {v4, p1, p2}, Lcom/flurry/org/codehaus/jackson/io/NumberOutput;->outputFullTriplet(I[BI)I

    move-result p2

    invoke-static {v3, p1, p2}, Lcom/flurry/org/codehaus/jackson/io/NumberOutput;->outputFullTriplet(I[BI)I

    move-result p2

    move v5, p2

    goto :goto_0

    :cond_6
    const/4 v0, 0x0

    goto :goto_2

    :cond_7
    add-int/lit8 v2, p2, 0x1

    const/16 v5, 0x31

    aput-byte v5, p1, p2

    move p2, v2

    goto :goto_3

    :cond_8
    invoke-static {v1, p1, p2}, Lcom/flurry/org/codehaus/jackson/io/NumberOutput;->outputLeadingTriplet(I[BI)I

    move-result p2

    goto :goto_4
.end method

.method public static outputInt(I[CI)I
    .locals 7

    if-gez p0, :cond_1

    const/high16 v5, -0x80000000

    if-ne p0, v5, :cond_0

    int-to-long v5, p0

    invoke-static {v5, v6, p1, p2}, Lcom/flurry/org/codehaus/jackson/io/NumberOutput;->outputLong(J[CI)I

    move-result v5

    :goto_0
    return v5

    :cond_0
    add-int/lit8 v2, p2, 0x1

    const/16 v5, 0x2d

    aput-char v5, p1, p2

    neg-int p0, p0

    move p2, v2

    :cond_1
    sget v5, Lcom/flurry/org/codehaus/jackson/io/NumberOutput;->MILLION:I

    if-ge p0, v5, :cond_4

    const/16 v5, 0x3e8

    if-ge p0, v5, :cond_3

    const/16 v5, 0xa

    if-ge p0, v5, :cond_2

    add-int/lit8 v2, p2, 0x1

    add-int/lit8 v5, p0, 0x30

    int-to-char v5, v5

    aput-char v5, p1, p2

    move p2, v2

    :goto_1
    move v5, p2

    goto :goto_0

    :cond_2
    invoke-static {p0, p1, p2}, Lcom/flurry/org/codehaus/jackson/io/NumberOutput;->outputLeadingTriplet(I[CI)I

    move-result p2

    goto :goto_1

    :cond_3
    div-int/lit16 v4, p0, 0x3e8

    mul-int/lit16 v5, v4, 0x3e8

    sub-int/2addr p0, v5

    invoke-static {v4, p1, p2}, Lcom/flurry/org/codehaus/jackson/io/NumberOutput;->outputLeadingTriplet(I[CI)I

    move-result p2

    invoke-static {p0, p1, p2}, Lcom/flurry/org/codehaus/jackson/io/NumberOutput;->outputFullTriplet(I[CI)I

    move-result p2

    goto :goto_1

    :cond_4
    sget v5, Lcom/flurry/org/codehaus/jackson/io/NumberOutput;->BILLION:I

    if-lt p0, v5, :cond_6

    const/4 v0, 0x1

    :goto_2
    if-eqz v0, :cond_5

    sget v5, Lcom/flurry/org/codehaus/jackson/io/NumberOutput;->BILLION:I

    sub-int/2addr p0, v5

    sget v5, Lcom/flurry/org/codehaus/jackson/io/NumberOutput;->BILLION:I

    if-lt p0, v5, :cond_7

    sget v5, Lcom/flurry/org/codehaus/jackson/io/NumberOutput;->BILLION:I

    sub-int/2addr p0, v5

    add-int/lit8 v2, p2, 0x1

    const/16 v5, 0x32

    aput-char v5, p1, p2

    move p2, v2

    :cond_5
    :goto_3
    div-int/lit16 v1, p0, 0x3e8

    mul-int/lit16 v5, v1, 0x3e8

    sub-int v3, p0, v5

    move p0, v1

    div-int/lit16 v1, v1, 0x3e8

    mul-int/lit16 v5, v1, 0x3e8

    sub-int v4, p0, v5

    if-eqz v0, :cond_8

    invoke-static {v1, p1, p2}, Lcom/flurry/org/codehaus/jackson/io/NumberOutput;->outputFullTriplet(I[CI)I

    move-result p2

    :goto_4
    invoke-static {v4, p1, p2}, Lcom/flurry/org/codehaus/jackson/io/NumberOutput;->outputFullTriplet(I[CI)I

    move-result p2

    invoke-static {v3, p1, p2}, Lcom/flurry/org/codehaus/jackson/io/NumberOutput;->outputFullTriplet(I[CI)I

    move-result p2

    move v5, p2

    goto :goto_0

    :cond_6
    const/4 v0, 0x0

    goto :goto_2

    :cond_7
    add-int/lit8 v2, p2, 0x1

    const/16 v5, 0x31

    aput-char v5, p1, p2

    move p2, v2

    goto :goto_3

    :cond_8
    invoke-static {v1, p1, p2}, Lcom/flurry/org/codehaus/jackson/io/NumberOutput;->outputLeadingTriplet(I[CI)I

    move-result p2

    goto :goto_4
.end method

.method private static outputLeadingTriplet(I[BI)I
    .locals 5

    shl-int/lit8 v1, p0, 0x2

    sget-object v4, Lcom/flurry/org/codehaus/jackson/io/NumberOutput;->LEADING_TRIPLETS:[C

    add-int/lit8 v2, v1, 0x1

    aget-char v0, v4, v1

    if-eqz v0, :cond_0

    add-int/lit8 v3, p2, 0x1

    int-to-byte v4, v0

    aput-byte v4, p1, p2

    move p2, v3

    :cond_0
    sget-object v4, Lcom/flurry/org/codehaus/jackson/io/NumberOutput;->LEADING_TRIPLETS:[C

    add-int/lit8 v1, v2, 0x1

    aget-char v0, v4, v2

    if-eqz v0, :cond_1

    add-int/lit8 v3, p2, 0x1

    int-to-byte v4, v0

    aput-byte v4, p1, p2

    move p2, v3

    :cond_1
    add-int/lit8 v3, p2, 0x1

    sget-object v4, Lcom/flurry/org/codehaus/jackson/io/NumberOutput;->LEADING_TRIPLETS:[C

    aget-char v4, v4, v1

    int-to-byte v4, v4

    aput-byte v4, p1, p2

    return v3
.end method

.method private static outputLeadingTriplet(I[CI)I
    .locals 5

    shl-int/lit8 v1, p0, 0x2

    sget-object v4, Lcom/flurry/org/codehaus/jackson/io/NumberOutput;->LEADING_TRIPLETS:[C

    add-int/lit8 v2, v1, 0x1

    aget-char v0, v4, v1

    if-eqz v0, :cond_0

    add-int/lit8 v3, p2, 0x1

    aput-char v0, p1, p2

    move p2, v3

    :cond_0
    sget-object v4, Lcom/flurry/org/codehaus/jackson/io/NumberOutput;->LEADING_TRIPLETS:[C

    add-int/lit8 v1, v2, 0x1

    aget-char v0, v4, v2

    if-eqz v0, :cond_1

    add-int/lit8 v3, p2, 0x1

    aput-char v0, p1, p2

    move p2, v3

    :cond_1
    add-int/lit8 v3, p2, 0x1

    sget-object v4, Lcom/flurry/org/codehaus/jackson/io/NumberOutput;->LEADING_TRIPLETS:[C

    aget-char v4, v4, v1

    aput-char v4, p1, p2

    return v3
.end method

.method public static outputLong(J[BI)I
    .locals 11

    const-wide/16 v9, 0x0

    cmp-long v9, p0, v9

    if-gez v9, :cond_4

    sget-wide v9, Lcom/flurry/org/codehaus/jackson/io/NumberOutput;->MIN_INT_AS_LONG:J

    cmp-long v9, p0, v9

    if-lez v9, :cond_0

    long-to-int v9, p0

    invoke-static {v9, p2, p3}, Lcom/flurry/org/codehaus/jackson/io/NumberOutput;->outputInt(I[BI)I

    move-result v5

    :goto_0
    return v5

    :cond_0
    const-wide/high16 v9, -0x8000000000000000L

    cmp-long v9, p0, v9

    if-nez v9, :cond_2

    sget-object v9, Lcom/flurry/org/codehaus/jackson/io/NumberOutput;->SMALLEST_LONG:Ljava/lang/String;

    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v2

    const/4 v0, 0x0

    move v5, p3

    :goto_1
    if-ge v0, v2, :cond_1

    add-int/lit8 p3, v5, 0x1

    sget-object v9, Lcom/flurry/org/codehaus/jackson/io/NumberOutput;->SMALLEST_LONG:Ljava/lang/String;

    invoke-virtual {v9, v0}, Ljava/lang/String;->charAt(I)C

    move-result v9

    int-to-byte v9, v9

    aput-byte v9, p2, v5

    add-int/lit8 v0, v0, 0x1

    move v5, p3

    goto :goto_1

    :cond_1
    move p3, v5

    goto :goto_0

    :cond_2
    add-int/lit8 v5, p3, 0x1

    const/16 v9, 0x2d

    aput-byte v9, p2, p3

    neg-long p0, p0

    move p3, v5

    :cond_3
    move v6, p3

    invoke-static {p0, p1}, Lcom/flurry/org/codehaus/jackson/io/NumberOutput;->calcLongStrLength(J)I

    move-result v9

    add-int/2addr p3, v9

    move v7, p3

    :goto_2
    sget-wide v9, Lcom/flurry/org/codehaus/jackson/io/NumberOutput;->MAX_INT_AS_LONG:J

    cmp-long v9, p0, v9

    if-lez v9, :cond_5

    add-int/lit8 v7, v7, -0x3

    sget-wide v9, Lcom/flurry/org/codehaus/jackson/io/NumberOutput;->THOUSAND_L:J

    div-long v3, p0, v9

    sget-wide v9, Lcom/flurry/org/codehaus/jackson/io/NumberOutput;->THOUSAND_L:J

    mul-long/2addr v9, v3

    sub-long v9, p0, v9

    long-to-int v8, v9

    invoke-static {v8, p2, v7}, Lcom/flurry/org/codehaus/jackson/io/NumberOutput;->outputFullTriplet(I[BI)I

    move-wide p0, v3

    goto :goto_2

    :cond_4
    sget-wide v9, Lcom/flurry/org/codehaus/jackson/io/NumberOutput;->MAX_INT_AS_LONG:J

    cmp-long v9, p0, v9

    if-gtz v9, :cond_3

    long-to-int v9, p0

    invoke-static {v9, p2, p3}, Lcom/flurry/org/codehaus/jackson/io/NumberOutput;->outputInt(I[BI)I

    move-result v5

    goto :goto_0

    :cond_5
    long-to-int v1, p0

    :goto_3
    const/16 v9, 0x3e8

    if-lt v1, v9, :cond_6

    add-int/lit8 v7, v7, -0x3

    div-int/lit16 v3, v1, 0x3e8

    mul-int/lit16 v9, v3, 0x3e8

    sub-int v8, v1, v9

    invoke-static {v8, p2, v7}, Lcom/flurry/org/codehaus/jackson/io/NumberOutput;->outputFullTriplet(I[BI)I

    move v1, v3

    goto :goto_3

    :cond_6
    invoke-static {v1, p2, v6}, Lcom/flurry/org/codehaus/jackson/io/NumberOutput;->outputLeadingTriplet(I[BI)I

    move v5, p3

    goto :goto_0
.end method

.method public static outputLong(J[CI)I
    .locals 10

    const-wide/16 v8, 0x0

    cmp-long v8, p0, v8

    if-gez v8, :cond_3

    sget-wide v8, Lcom/flurry/org/codehaus/jackson/io/NumberOutput;->MIN_INT_AS_LONG:J

    cmp-long v8, p0, v8

    if-lez v8, :cond_0

    long-to-int v8, p0

    invoke-static {v8, p2, p3}, Lcom/flurry/org/codehaus/jackson/io/NumberOutput;->outputInt(I[CI)I

    move-result v8

    :goto_0
    return v8

    :cond_0
    const-wide/high16 v8, -0x8000000000000000L

    cmp-long v8, p0, v8

    if-nez v8, :cond_1

    sget-object v8, Lcom/flurry/org/codehaus/jackson/io/NumberOutput;->SMALLEST_LONG:Ljava/lang/String;

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v1

    sget-object v8, Lcom/flurry/org/codehaus/jackson/io/NumberOutput;->SMALLEST_LONG:Ljava/lang/String;

    const/4 v9, 0x0

    invoke-virtual {v8, v9, v1, p2, p3}, Ljava/lang/String;->getChars(II[CI)V

    add-int v8, p3, v1

    goto :goto_0

    :cond_1
    add-int/lit8 v4, p3, 0x1

    const/16 v8, 0x2d

    aput-char v8, p2, p3

    neg-long p0, p0

    move p3, v4

    :cond_2
    move v5, p3

    invoke-static {p0, p1}, Lcom/flurry/org/codehaus/jackson/io/NumberOutput;->calcLongStrLength(J)I

    move-result v8

    add-int/2addr p3, v8

    move v6, p3

    :goto_1
    sget-wide v8, Lcom/flurry/org/codehaus/jackson/io/NumberOutput;->MAX_INT_AS_LONG:J

    cmp-long v8, p0, v8

    if-lez v8, :cond_4

    add-int/lit8 v6, v6, -0x3

    sget-wide v8, Lcom/flurry/org/codehaus/jackson/io/NumberOutput;->THOUSAND_L:J

    div-long v2, p0, v8

    sget-wide v8, Lcom/flurry/org/codehaus/jackson/io/NumberOutput;->THOUSAND_L:J

    mul-long/2addr v8, v2

    sub-long v8, p0, v8

    long-to-int v7, v8

    invoke-static {v7, p2, v6}, Lcom/flurry/org/codehaus/jackson/io/NumberOutput;->outputFullTriplet(I[CI)I

    move-wide p0, v2

    goto :goto_1

    :cond_3
    sget-wide v8, Lcom/flurry/org/codehaus/jackson/io/NumberOutput;->MAX_INT_AS_LONG:J

    cmp-long v8, p0, v8

    if-gtz v8, :cond_2

    long-to-int v8, p0

    invoke-static {v8, p2, p3}, Lcom/flurry/org/codehaus/jackson/io/NumberOutput;->outputInt(I[CI)I

    move-result v8

    goto :goto_0

    :cond_4
    long-to-int v0, p0

    :goto_2
    const/16 v8, 0x3e8

    if-lt v0, v8, :cond_5

    add-int/lit8 v6, v6, -0x3

    div-int/lit16 v2, v0, 0x3e8

    mul-int/lit16 v8, v2, 0x3e8

    sub-int v7, v0, v8

    invoke-static {v7, p2, v6}, Lcom/flurry/org/codehaus/jackson/io/NumberOutput;->outputFullTriplet(I[CI)I

    move v0, v2

    goto :goto_2

    :cond_5
    invoke-static {v0, p2, v5}, Lcom/flurry/org/codehaus/jackson/io/NumberOutput;->outputLeadingTriplet(I[CI)I

    move v8, p3

    goto :goto_0
.end method

.method public static toString(D)Ljava/lang/String;
    .locals 1

    invoke-static {p0, p1}, Ljava/lang/Double;->toString(D)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static toString(I)Ljava/lang/String;
    .locals 2

    sget-object v1, Lcom/flurry/org/codehaus/jackson/io/NumberOutput;->sSmallIntStrs:[Ljava/lang/String;

    array-length v1, v1

    if-ge p0, v1, :cond_1

    if-ltz p0, :cond_0

    sget-object v1, Lcom/flurry/org/codehaus/jackson/io/NumberOutput;->sSmallIntStrs:[Ljava/lang/String;

    aget-object v1, v1, p0

    :goto_0
    return-object v1

    :cond_0
    neg-int v1, p0

    add-int/lit8 v0, v1, -0x1

    sget-object v1, Lcom/flurry/org/codehaus/jackson/io/NumberOutput;->sSmallIntStrs2:[Ljava/lang/String;

    array-length v1, v1

    if-ge v0, v1, :cond_1

    sget-object v1, Lcom/flurry/org/codehaus/jackson/io/NumberOutput;->sSmallIntStrs2:[Ljava/lang/String;

    aget-object v1, v1, v0

    goto :goto_0

    :cond_1
    invoke-static {p0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_0
.end method

.method public static toString(J)Ljava/lang/String;
    .locals 2

    const-wide/32 v0, 0x7fffffff

    cmp-long v0, p0, v0

    if-gtz v0, :cond_0

    const-wide/32 v0, -0x80000000

    cmp-long v0, p0, v0

    if-ltz v0, :cond_0

    long-to-int v0, p0

    invoke-static {v0}, Lcom/flurry/org/codehaus/jackson/io/NumberOutput;->toString(I)Ljava/lang/String;

    move-result-object v0

    :goto_0
    return-object v0

    :cond_0
    invoke-static {p0, p1}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v0

    goto :goto_0
.end method
