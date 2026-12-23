.class public Lcom/dchoc/parser/ParserHelpers;
.super Ljava/lang/Object;


# static fields
.field public static final BOOLEAN_FALSE:Ljava/lang/String; = "No"

.field public static final BOOLEAN_TRUE:Ljava/lang/String; = "Yes"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static toBoolean(Ljava/lang/String;II)Z
    .locals 2

    if-nez p1, :cond_0

    if-nez p2, :cond_0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p2

    :cond_0
    sub-int v0, p2, p1

    const-string v1, "Yes"

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-ne v0, v1, :cond_1

    const-string v0, "Yes"

    invoke-virtual {p0, v0, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;I)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public static toInteger(Ljava/lang/String;II)I
    .locals 6

    const/4 v1, 0x0

    if-nez p1, :cond_0

    if-nez p2, :cond_0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p2

    :cond_0
    const/4 v0, 0x1

    move v2, v1

    move v3, v0

    move v0, v1

    :goto_0
    sub-int v4, p2, p1

    if-ge v2, v4, :cond_3

    add-int/lit8 v4, p2, -0x1

    sub-int/2addr v4, v2

    invoke-virtual {p0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-static {v4}, Ljava/lang/Character;->isDigit(C)Z

    move-result v5

    if-eqz v5, :cond_1

    const/16 v5, 0xa

    invoke-static {v4, v5}, Ljava/lang/Character;->digit(CI)I

    move-result v4

    mul-int/2addr v4, v3

    add-int/2addr v0, v4

    :goto_1
    mul-int/lit8 v3, v3, 0xa

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    const/16 v5, 0x2d

    if-ne v4, v5, :cond_2

    sub-int v4, p2, p1

    add-int/lit8 v4, v4, -0x1

    if-ne v2, v4, :cond_2

    neg-int v0, v0

    goto :goto_1

    :cond_2
    move v0, v1

    :cond_3
    return v0
.end method

.method public static toIntegerArray(Ljava/lang/String;II)[I
    .locals 6

    const/16 v5, 0x2c

    const/4 v1, 0x1

    if-nez p1, :cond_0

    if-nez p2, :cond_0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p2

    :cond_0
    move v2, p1

    move v0, v1

    :goto_0
    if-ge v2, p2, :cond_2

    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    if-ne v3, v5, :cond_1

    add-int/lit8 v0, v0, 0x1

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    new-array v3, v0, [I

    const/4 v0, 0x0

    move v2, v0

    :goto_1
    if-ge p1, p2, :cond_4

    move v0, v1

    :goto_2
    add-int v4, p1, v0

    if-ge v4, p2, :cond_3

    add-int v4, p1, v0

    invoke-virtual {p0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v4

    if-eq v4, v5, :cond_3

    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    :cond_3
    add-int v4, p1, v0

    invoke-static {p0, p1, v4}, Lcom/dchoc/parser/ParserHelpers;->toInteger(Ljava/lang/String;II)I

    move-result v4

    aput v4, v3, v2

    add-int/lit8 v2, v2, 0x1

    add-int/lit8 v0, v0, 0x1

    add-int/2addr p1, v0

    goto :goto_1

    :cond_4
    return-object v3
.end method

.method public static toObject(Ljava/lang/String;II)Ljava/lang/Object;
    .locals 5

    const/4 v1, 0x1

    const/4 v0, 0x0

    if-nez p1, :cond_0

    if-nez p2, :cond_0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p2

    :cond_0
    sub-int v2, p2, p1

    const-string v3, "Yes"

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-ne v2, v3, :cond_2

    const-string v3, "Yes"

    invoke-virtual {p0, v3, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;I)Z

    move-result v3

    if-eqz v3, :cond_2

    new-instance p0, Ljava/lang/Boolean;

    invoke-direct {p0, v1}, Ljava/lang/Boolean;-><init>(Z)V

    :cond_1
    :goto_0
    return-object p0

    :cond_2
    const-string v3, "No"

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-ne v2, v3, :cond_3

    const-string v2, "No"

    invoke-virtual {p0, v2, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;I)Z

    move-result v2

    if-eqz v2, :cond_3

    new-instance p0, Ljava/lang/Boolean;

    invoke-direct {p0, v0}, Ljava/lang/Boolean;-><init>(Z)V

    goto :goto_0

    :cond_3
    move v2, v1

    move v1, v0

    :goto_1
    sub-int v3, p2, p1

    if-ge v1, v3, :cond_6

    add-int/lit8 v3, p2, -0x1

    sub-int/2addr v3, v1

    invoke-virtual {p0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v3

    invoke-static {v3}, Ljava/lang/Character;->isDigit(C)Z

    move-result v4

    if-eqz v4, :cond_4

    const/16 v4, 0xa

    invoke-static {v3, v4}, Ljava/lang/Character;->digit(CI)I

    move-result v3

    mul-int/2addr v3, v2

    add-int/2addr v0, v3

    :goto_2
    mul-int/lit8 v2, v2, 0xa

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_4
    const/16 v4, 0x2d

    if-ne v3, v4, :cond_5

    sub-int v3, p2, p1

    add-int/lit8 v3, v3, -0x1

    if-ne v1, v3, :cond_5

    neg-int v0, v0

    goto :goto_2

    :cond_5
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-eq v0, p2, :cond_1

    invoke-virtual {p0, p1, p2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_6
    new-instance p0, Ljava/lang/Integer;

    invoke-direct {p0, v0}, Ljava/lang/Integer;-><init>(I)V

    goto :goto_0
.end method

.method public static toObjectArray(Ljava/lang/String;II)[Ljava/lang/Object;
    .locals 7

    const/16 v6, 0x3a

    const/16 v5, 0x2c

    const/4 v1, 0x1

    if-nez p1, :cond_0

    if-nez p2, :cond_0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p2

    :cond_0
    move v2, p1

    move v0, v1

    :goto_0
    if-ge v2, p2, :cond_3

    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    if-eq v3, v5, :cond_1

    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    if-ne v3, v6, :cond_2

    :cond_1
    add-int/lit8 v0, v0, 0x1

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_3
    new-array v3, v0, [Ljava/lang/Object;

    const/4 v0, 0x0

    move v2, v0

    :goto_1
    if-ge p1, p2, :cond_5

    move v0, v1

    :goto_2
    add-int v4, p1, v0

    if-ge v4, p2, :cond_4

    add-int v4, p1, v0

    invoke-virtual {p0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v4

    if-eq v4, v5, :cond_4

    add-int v4, p1, v0

    invoke-virtual {p0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v4

    if-eq v4, v6, :cond_4

    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    :cond_4
    add-int v4, p1, v0

    invoke-static {p0, p1, v4}, Lcom/dchoc/parser/ParserHelpers;->toObject(Ljava/lang/String;II)Ljava/lang/Object;

    move-result-object v4

    aput-object v4, v3, v2

    add-int/lit8 v2, v2, 0x1

    add-int/lit8 v0, v0, 0x1

    add-int/2addr p1, v0

    goto :goto_1

    :cond_5
    return-object v3
.end method

.method public static toString(Ljava/lang/String;II)Ljava/lang/String;
    .locals 0

    if-nez p1, :cond_0

    if-nez p2, :cond_0

    :goto_0
    return-object p0

    :cond_0
    invoke-virtual {p0, p1, p2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    goto :goto_0
.end method
