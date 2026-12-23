.class public final Lcom/flurry/org/codehaus/jackson/io/NumberInput;
.super Ljava/lang/Object;
.source "NumberInput.java"


# static fields
.field static final L_BILLION:J = 0x3b9aca00L

.field static final MAX_LONG_STR:Ljava/lang/String;

.field static final MIN_LONG_STR_NO_SIGN:Ljava/lang/String;

.field public static final NASTY_SMALL_DOUBLE:Ljava/lang/String; = "2.2250738585072012e-308"


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const-wide/high16 v0, -0x8000000000000000L

    invoke-static {v0, v1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/flurry/org/codehaus/jackson/io/NumberInput;->MIN_LONG_STR_NO_SIGN:Ljava/lang/String;

    const-wide v0, 0x7fffffffffffffffL

    invoke-static {v0, v1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/flurry/org/codehaus/jackson/io/NumberInput;->MAX_LONG_STR:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static final inLongRange(Ljava/lang/String;Z)Z
    .locals 9

    const/4 v6, 0x0

    const/4 v5, 0x1

    if-eqz p1, :cond_1

    sget-object v2, Lcom/flurry/org/codehaus/jackson/io/NumberInput;->MIN_LONG_STR_NO_SIGN:Ljava/lang/String;

    :goto_0
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v1

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-ge v0, v1, :cond_2

    :cond_0
    :goto_1
    return v5

    :cond_1
    sget-object v2, Lcom/flurry/org/codehaus/jackson/io/NumberInput;->MAX_LONG_STR:Ljava/lang/String;

    goto :goto_0

    :cond_2
    if-le v0, v1, :cond_3

    move v5, v6

    goto :goto_1

    :cond_3
    const/4 v4, 0x0

    :goto_2
    if-ge v4, v1, :cond_0

    invoke-virtual {p0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v7

    invoke-virtual {v2, v4}, Ljava/lang/String;->charAt(I)C

    move-result v8

    sub-int v3, v7, v8

    if-eqz v3, :cond_4

    if-ltz v3, :cond_0

    move v5, v6

    goto :goto_1

    :cond_4
    add-int/lit8 v4, v4, 0x1

    goto :goto_2
.end method

.method public static final inLongRange([CIIZ)Z
    .locals 8

    const/4 v5, 0x0

    const/4 v4, 0x1

    if-eqz p3, :cond_1

    sget-object v1, Lcom/flurry/org/codehaus/jackson/io/NumberInput;->MIN_LONG_STR_NO_SIGN:Ljava/lang/String;

    :goto_0
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v0

    if-ge p2, v0, :cond_2

    :cond_0
    :goto_1
    return v4

    :cond_1
    sget-object v1, Lcom/flurry/org/codehaus/jackson/io/NumberInput;->MAX_LONG_STR:Ljava/lang/String;

    goto :goto_0

    :cond_2
    if-le p2, v0, :cond_3

    move v4, v5

    goto :goto_1

    :cond_3
    const/4 v3, 0x0

    :goto_2
    if-ge v3, v0, :cond_0

    add-int v6, p1, v3

    aget-char v6, p0, v6

    invoke-virtual {v1, v3}, Ljava/lang/String;->charAt(I)C

    move-result v7

    sub-int v2, v6, v7

    if-eqz v2, :cond_4

    if-ltz v2, :cond_0

    move v4, v5

    goto :goto_1

    :cond_4
    add-int/lit8 v3, v3, 0x1

    goto :goto_2
.end method

.method public static parseAsDouble(Ljava/lang/String;D)D
    .locals 2

    if-nez p0, :cond_1

    :cond_0
    :goto_0
    return-wide p1

    :cond_1
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_0

    :try_start_0
    invoke-static {p0}, Lcom/flurry/org/codehaus/jackson/io/NumberInput;->parseDouble(Ljava/lang/String;)D
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    move-result-wide p1

    goto :goto_0

    :catch_0
    move-exception v1

    goto :goto_0
.end method

.method public static parseAsInt(Ljava/lang/String;I)I
    .locals 6

    if-nez p0, :cond_1

    :cond_0
    :goto_0
    return p1

    :cond_1
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    if-eqz v3, :cond_0

    const/4 v2, 0x0

    if-ge v2, v3, :cond_2

    const/4 v4, 0x0

    invoke-virtual {p0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v4, 0x2b

    if-ne v0, v4, :cond_4

    const/4 v4, 0x1

    invoke-virtual {p0, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    :cond_2
    :goto_1
    if-ge v2, v3, :cond_6

    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v4, 0x39

    if-gt v0, v4, :cond_3

    const/16 v4, 0x30

    if-ge v0, v4, :cond_5

    :cond_3
    :try_start_0
    invoke-static {p0}, Lcom/flurry/org/codehaus/jackson/io/NumberInput;->parseDouble(Ljava/lang/String;)D
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    move-result-wide v4

    double-to-int p1, v4

    goto :goto_0

    :cond_4
    const/16 v4, 0x2d

    if-ne v0, v4, :cond_2

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :catch_0
    move-exception v1

    goto :goto_0

    :cond_5
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_6
    :try_start_1
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    :try_end_1
    .catch Ljava/lang/NumberFormatException; {:try_start_1 .. :try_end_1} :catch_1

    move-result p1

    goto :goto_0

    :catch_1
    move-exception v4

    goto :goto_0
.end method

.method public static parseAsLong(Ljava/lang/String;J)J
    .locals 6

    if-nez p0, :cond_1

    :cond_0
    :goto_0
    return-wide p1

    :cond_1
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    if-eqz v3, :cond_0

    const/4 v2, 0x0

    if-ge v2, v3, :cond_2

    const/4 v4, 0x0

    invoke-virtual {p0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v4, 0x2b

    if-ne v0, v4, :cond_4

    const/4 v4, 0x1

    invoke-virtual {p0, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    :cond_2
    :goto_1
    if-ge v2, v3, :cond_6

    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v4, 0x39

    if-gt v0, v4, :cond_3

    const/16 v4, 0x30

    if-ge v0, v4, :cond_5

    :cond_3
    :try_start_0
    invoke-static {p0}, Lcom/flurry/org/codehaus/jackson/io/NumberInput;->parseDouble(Ljava/lang/String;)D
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    move-result-wide v4

    double-to-long p1, v4

    goto :goto_0

    :cond_4
    const/16 v4, 0x2d

    if-ne v0, v4, :cond_2

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :catch_0
    move-exception v1

    goto :goto_0

    :cond_5
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_6
    :try_start_1
    invoke-static {p0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J
    :try_end_1
    .catch Ljava/lang/NumberFormatException; {:try_start_1 .. :try_end_1} :catch_1

    move-result-wide p1

    goto :goto_0

    :catch_1
    move-exception v4

    goto :goto_0
.end method

.method public static final parseDouble(Ljava/lang/String;)D
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/NumberFormatException;
        }
    .end annotation

    const-string v0, "2.2250738585072012e-308"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-wide/high16 v0, 0x10000000000000L

    :goto_0
    return-wide v0

    :cond_0
    invoke-static {p0}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v0

    goto :goto_0
.end method

.method public static final parseInt(Ljava/lang/String;)I
    .locals 10

    const/4 v6, 0x1

    const/4 v2, 0x0

    const/16 v9, 0x39

    const/16 v8, 0x30

    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v7, 0x2d

    if-ne v0, v7, :cond_0

    move v2, v6

    :cond_0
    const/4 v4, 0x1

    if-eqz v2, :cond_5

    if-eq v1, v6, :cond_1

    const/16 v6, 0xa

    if-le v1, v6, :cond_3

    :cond_1
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    :cond_2
    :goto_0
    return v3

    :cond_3
    add-int/lit8 v5, v4, 0x1

    invoke-virtual {p0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v0

    :goto_1
    if-gt v0, v9, :cond_4

    if-ge v0, v8, :cond_6

    :cond_4
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    move v4, v5

    goto :goto_0

    :cond_5
    const/16 v6, 0x9

    if-le v1, v6, :cond_10

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    goto :goto_0

    :cond_6
    add-int/lit8 v3, v0, -0x30

    if-ge v5, v1, :cond_e

    add-int/lit8 v4, v5, 0x1

    invoke-virtual {p0, v5}, Ljava/lang/String;->charAt(I)C

    move-result v0

    if-gt v0, v9, :cond_7

    if-ge v0, v8, :cond_8

    :cond_7
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    goto :goto_0

    :cond_8
    mul-int/lit8 v6, v3, 0xa

    add-int/lit8 v7, v0, -0x30

    add-int v3, v6, v7

    if-ge v4, v1, :cond_f

    add-int/lit8 v5, v4, 0x1

    invoke-virtual {p0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v0

    if-gt v0, v9, :cond_9

    if-ge v0, v8, :cond_a

    :cond_9
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    move v4, v5

    goto :goto_0

    :cond_a
    mul-int/lit8 v6, v3, 0xa

    add-int/lit8 v7, v0, -0x30

    add-int v3, v6, v7

    if-ge v5, v1, :cond_e

    :cond_b
    move v4, v5

    add-int/lit8 v5, v4, 0x1

    invoke-virtual {p0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v0

    if-gt v0, v9, :cond_c

    if-ge v0, v8, :cond_d

    :cond_c
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    move v4, v5

    goto :goto_0

    :cond_d
    mul-int/lit8 v6, v3, 0xa

    add-int/lit8 v7, v0, -0x30

    add-int v3, v6, v7

    if-lt v5, v1, :cond_b

    :cond_e
    move v4, v5

    :cond_f
    if-eqz v2, :cond_2

    neg-int v3, v3

    goto :goto_0

    :cond_10
    move v5, v4

    goto :goto_1
.end method

.method public static final parseInt([CII)I
    .locals 3

    aget-char v1, p0, p1

    add-int/lit8 v0, v1, -0x30

    add-int/2addr p2, p1

    add-int/lit8 p1, p1, 0x1

    if-ge p1, p2, :cond_0

    mul-int/lit8 v1, v0, 0xa

    aget-char v2, p0, p1

    add-int/lit8 v2, v2, -0x30

    add-int v0, v1, v2

    add-int/lit8 p1, p1, 0x1

    if-ge p1, p2, :cond_0

    mul-int/lit8 v1, v0, 0xa

    aget-char v2, p0, p1

    add-int/lit8 v2, v2, -0x30

    add-int v0, v1, v2

    add-int/lit8 p1, p1, 0x1

    if-ge p1, p2, :cond_0

    mul-int/lit8 v1, v0, 0xa

    aget-char v2, p0, p1

    add-int/lit8 v2, v2, -0x30

    add-int v0, v1, v2

    add-int/lit8 p1, p1, 0x1

    if-ge p1, p2, :cond_0

    mul-int/lit8 v1, v0, 0xa

    aget-char v2, p0, p1

    add-int/lit8 v2, v2, -0x30

    add-int v0, v1, v2

    add-int/lit8 p1, p1, 0x1

    if-ge p1, p2, :cond_0

    mul-int/lit8 v1, v0, 0xa

    aget-char v2, p0, p1

    add-int/lit8 v2, v2, -0x30

    add-int v0, v1, v2

    add-int/lit8 p1, p1, 0x1

    if-ge p1, p2, :cond_0

    mul-int/lit8 v1, v0, 0xa

    aget-char v2, p0, p1

    add-int/lit8 v2, v2, -0x30

    add-int v0, v1, v2

    add-int/lit8 p1, p1, 0x1

    if-ge p1, p2, :cond_0

    mul-int/lit8 v1, v0, 0xa

    aget-char v2, p0, p1

    add-int/lit8 v2, v2, -0x30

    add-int v0, v1, v2

    add-int/lit8 p1, p1, 0x1

    if-ge p1, p2, :cond_0

    mul-int/lit8 v1, v0, 0xa

    aget-char v2, p0, p1

    add-int/lit8 v2, v2, -0x30

    add-int v0, v1, v2

    :cond_0
    return v0
.end method

.method public static final parseLong(Ljava/lang/String;)J
    .locals 3

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x9

    if-gt v0, v1, :cond_0

    invoke-static {p0}, Lcom/flurry/org/codehaus/jackson/io/NumberInput;->parseInt(Ljava/lang/String;)I

    move-result v1

    int-to-long v1, v1

    :goto_0
    return-wide v1

    :cond_0
    invoke-static {p0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v1

    goto :goto_0
.end method

.method public static final parseLong([CII)J
    .locals 7

    add-int/lit8 v0, p2, -0x9

    invoke-static {p0, p1, v0}, Lcom/flurry/org/codehaus/jackson/io/NumberInput;->parseInt([CII)I

    move-result v3

    int-to-long v3, v3

    const-wide/32 v5, 0x3b9aca00

    mul-long v1, v3, v5

    add-int v3, p1, v0

    const/16 v4, 0x9

    invoke-static {p0, v3, v4}, Lcom/flurry/org/codehaus/jackson/io/NumberInput;->parseInt([CII)I

    move-result v3

    int-to-long v3, v3

    add-long/2addr v3, v1

    return-wide v3
.end method
