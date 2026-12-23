.class public Lcom/dchoc/idead/network/Base64;
.super Ljava/lang/Object;


# static fields
.field private static final A_CHAR:C = 'A'

.field private static final DOUBLE_A_CHAR:C = '*'

.field private static final DOUBLE_A_STRING:Ljava/lang/String; = "AA"

.field private static final DOUBLE_PADDING_STRING:Ljava/lang/String; = "||"

.field private static final EMPTY_SPACE_CHAR:C = ' '

.field private static final PADDING:C = '|'

.field private static final PADDING_STRING:Ljava/lang/String; = "|"

.field private static final SKIP_CHARACTER:C = ' '

.field private static final TRIPLE_A_CHAR:C = '|'

.field private static final TRIPLE_A_STRING:Ljava/lang/String; = "AAA"

.field private static smAlphabets:Ljava/lang/String;

.field private static smIntegers:[I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    const-string v0, "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789_-"

    sput-object v0, Lcom/dchoc/idead/network/Base64;->smAlphabets:Ljava/lang/String;

    const/16 v0, 0x80

    new-array v0, v0, [I

    sput-object v0, Lcom/dchoc/idead/network/Base64;->smIntegers:[I

    const/4 v0, 0x0

    :goto_0
    sget-object v1, Lcom/dchoc/idead/network/Base64;->smAlphabets:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-ge v0, v1, :cond_0

    sget-object v1, Lcom/dchoc/idead/network/Base64;->smIntegers:[I

    sget-object v2, Lcom/dchoc/idead/network/Base64;->smAlphabets:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/String;->charAt(I)C

    move-result v2

    aput v0, v1, v2

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static appendChar(CILjava/lang/StringBuffer;)I
    .locals 3

    const/16 v2, 0x41

    if-ne p0, v2, :cond_4

    add-int/lit8 v0, p1, 0x1

    :goto_0
    return v0

    :goto_1
    const/4 v1, 0x3

    if-lt v0, v1, :cond_0

    const/16 v1, 0x7c

    invoke-virtual {p2, v1}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    add-int/lit8 v0, v0, -0x3

    goto :goto_1

    :cond_0
    const/4 v1, 0x2

    if-ne v0, v1, :cond_1

    const/16 v1, 0x2a

    invoke-virtual {p2, v1}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    add-int/lit8 v0, v0, -0x2

    :cond_1
    const/4 v1, 0x1

    if-ne v0, v1, :cond_2

    invoke-virtual {p2, v2}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    :cond_2
    const/16 v0, 0x20

    if-eq p0, v0, :cond_3

    invoke-virtual {p2, p0}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    :cond_3
    const/4 v0, 0x0

    goto :goto_0

    :cond_4
    move v0, p1

    goto :goto_1
.end method

.method public static decode(Ljava/lang/String;)[B
    .locals 7

    const/4 v1, 0x0

    :try_start_0
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    shl-int/lit8 v2, v2, 0x1

    invoke-direct {v0, v2}, Ljava/lang/StringBuffer;-><init>(I)V

    const/16 v2, 0x2a

    const-string v3, "AA"

    invoke-static {p0, v2, v3, v0}, Lcom/dchoc/idead/network/Base64;->replace(Ljava/lang/String;CLjava/lang/String;Ljava/lang/StringBuffer;)Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0x20

    const-string v4, "AA"

    invoke-static {v2, v3, v4, v0}, Lcom/dchoc/idead/network/Base64;->replace(Ljava/lang/String;CLjava/lang/String;Ljava/lang/StringBuffer;)Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0x7c

    const-string v4, "AAA"

    invoke-static {v2, v3, v4, v0}, Lcom/dchoc/idead/network/Base64;->replace(Ljava/lang/String;CLjava/lang/String;Ljava/lang/StringBuffer;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    rem-int/lit8 v2, v2, 0x4

    packed-switch v2, :pswitch_data_0

    move-object v3, v0

    :goto_0
    const-string/jumbo v0, "||"

    invoke-virtual {v3, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x2

    :goto_1
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v2

    mul-int/lit8 v2, v2, 0x3

    div-int/lit8 v2, v2, 0x4

    sub-int v0, v2, v0

    new-array v0, v0, [B

    move v2, v1

    :goto_2
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    if-ge v1, v4, :cond_0

    sget-object v4, Lcom/dchoc/idead/network/Base64;->smIntegers:[I

    invoke-virtual {v3, v1}, Ljava/lang/String;->charAt(I)C

    move-result v5

    aget v4, v4, v5

    sget-object v5, Lcom/dchoc/idead/network/Base64;->smIntegers:[I

    add-int/lit8 v6, v1, 0x1

    invoke-virtual {v3, v6}, Ljava/lang/String;->charAt(I)C

    move-result v6

    aget v5, v5, v6

    shl-int/lit8 v4, v4, 0x2

    shr-int/lit8 v6, v5, 0x4

    or-int/2addr v4, v6

    and-int/lit16 v4, v4, 0xff

    int-to-byte v4, v4

    aput-byte v4, v0, v2

    add-int/lit8 v2, v2, 0x1

    array-length v4, v0

    if-lt v2, v4, :cond_3

    :cond_0
    :goto_3
    return-object v0

    :pswitch_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string/jumbo v2, "||"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    move-object v3, v0

    goto :goto_0

    :pswitch_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string/jumbo v2, "|"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    move-object v3, v0

    goto :goto_0

    :cond_1
    const-string/jumbo v0, "|"

    invoke-virtual {v3, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    const/4 v0, 0x1

    goto :goto_1

    :cond_2
    move v0, v1

    goto :goto_1

    :cond_3
    sget-object v4, Lcom/dchoc/idead/network/Base64;->smIntegers:[I

    add-int/lit8 v6, v1, 0x2

    invoke-virtual {v3, v6}, Ljava/lang/String;->charAt(I)C

    move-result v6

    aget v4, v4, v6

    shl-int/lit8 v5, v5, 0x4

    shr-int/lit8 v6, v4, 0x2

    or-int/2addr v5, v6

    and-int/lit16 v5, v5, 0xff

    int-to-byte v5, v5

    aput-byte v5, v0, v2

    add-int/lit8 v2, v2, 0x1

    array-length v5, v0

    if-ge v2, v5, :cond_0

    sget-object v5, Lcom/dchoc/idead/network/Base64;->smIntegers:[I

    add-int/lit8 v6, v1, 0x3

    invoke-virtual {v3, v6}, Ljava/lang/String;->charAt(I)C

    move-result v6

    aget v5, v5, v6

    shl-int/lit8 v4, v4, 0x6

    or-int/2addr v4, v5

    and-int/lit16 v4, v4, 0xff

    int-to-byte v4, v4

    aput-byte v4, v0, v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 v2, v2, 0x1

    add-int/lit8 v1, v1, 0x4

    goto/16 :goto_2

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    const/4 v0, 0x0

    goto :goto_3

    nop

    :pswitch_data_0
    .packed-switch 0x2
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method public static encode([B)Ljava/lang/String;
    .locals 11

    const/4 v1, 0x0

    array-length v5, p0

    add-int/lit8 v0, v5, 0x2

    div-int/lit8 v0, v0, 0x3

    mul-int/lit8 v0, v0, 0x4

    new-instance v6, Ljava/lang/StringBuffer;

    invoke-direct {v6, v0}, Ljava/lang/StringBuffer;-><init>(I)V

    move v2, v1

    move v0, v1

    :goto_0
    if-ge v0, v5, :cond_2

    aget-byte v7, p0, v0

    add-int/lit8 v4, v0, 0x1

    if-ge v4, v5, :cond_0

    aget-byte v0, p0, v4

    move v3, v0

    :goto_1
    add-int/lit8 v4, v4, 0x1

    if-ge v4, v5, :cond_1

    aget-byte v0, p0, v4

    :goto_2
    add-int/lit8 v4, v4, 0x1

    sget-object v8, Lcom/dchoc/idead/network/Base64;->smAlphabets:Ljava/lang/String;

    shr-int/lit8 v9, v7, 0x2

    and-int/lit8 v9, v9, 0x3f

    invoke-virtual {v8, v9}, Ljava/lang/String;->charAt(I)C

    move-result v8

    sget-object v9, Lcom/dchoc/idead/network/Base64;->smAlphabets:Ljava/lang/String;

    shl-int/lit8 v7, v7, 0x4

    and-int/lit16 v10, v3, 0xff

    shr-int/lit8 v10, v10, 0x4

    or-int/2addr v7, v10

    and-int/lit8 v7, v7, 0x3f

    invoke-virtual {v9, v7}, Ljava/lang/String;->charAt(I)C

    move-result v7

    sget-object v9, Lcom/dchoc/idead/network/Base64;->smAlphabets:Ljava/lang/String;

    shl-int/lit8 v3, v3, 0x2

    and-int/lit16 v10, v0, 0xff

    shr-int/lit8 v10, v10, 0x6

    or-int/2addr v3, v10

    and-int/lit8 v3, v3, 0x3f

    invoke-virtual {v9, v3}, Ljava/lang/String;->charAt(I)C

    move-result v3

    sget-object v9, Lcom/dchoc/idead/network/Base64;->smAlphabets:Ljava/lang/String;

    and-int/lit8 v0, v0, 0x3f

    invoke-virtual {v9, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    invoke-static {v8, v2, v6}, Lcom/dchoc/idead/network/Base64;->appendChar(CILjava/lang/StringBuffer;)I

    move-result v2

    invoke-static {v7, v2, v6}, Lcom/dchoc/idead/network/Base64;->appendChar(CILjava/lang/StringBuffer;)I

    move-result v2

    invoke-static {v3, v2, v6}, Lcom/dchoc/idead/network/Base64;->appendChar(CILjava/lang/StringBuffer;)I

    move-result v2

    invoke-static {v0, v2, v6}, Lcom/dchoc/idead/network/Base64;->appendChar(CILjava/lang/StringBuffer;)I

    move-result v2

    move v0, v4

    goto :goto_0

    :cond_0
    move v3, v1

    goto :goto_1

    :cond_1
    move v0, v1

    goto :goto_2

    :cond_2
    rem-int/lit8 v0, v5, 0x3

    packed-switch v0, :pswitch_data_0

    move v0, v2

    :goto_3
    const/16 v1, 0x20

    invoke-static {v1, v0, v6}, Lcom/dchoc/idead/network/Base64;->appendChar(CILjava/lang/StringBuffer;)I

    invoke-virtual {v6}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :pswitch_0
    add-int/lit8 v0, v2, -0x2

    goto :goto_3

    :pswitch_1
    add-int/lit8 v0, v2, -0x1

    goto :goto_3

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method private static replace(Ljava/lang/String;CLjava/lang/String;Ljava/lang/StringBuffer;)Ljava/lang/String;
    .locals 4

    const/4 v0, 0x0

    const/4 v3, -0x1

    invoke-virtual {p0, p1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    if-ne v1, v3, :cond_0

    :goto_0
    return-object p0

    :cond_0
    if-nez p3, :cond_2

    new-instance p3, Ljava/lang/StringBuffer;

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    shl-int/lit8 v2, v2, 0x1

    invoke-direct {p3, v2}, Ljava/lang/StringBuffer;-><init>(I)V

    :goto_1
    if-eq v1, v3, :cond_3

    if-eq v1, v0, :cond_1

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    :cond_1
    invoke-virtual {p3, p2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    add-int/lit8 v0, v1, 0x1

    invoke-virtual {p0, p1, v0}, Ljava/lang/String;->indexOf(II)I

    move-result v1

    goto :goto_1

    :cond_2
    invoke-virtual {p3, v0}, Ljava/lang/StringBuffer;->setLength(I)V

    goto :goto_1

    :cond_3
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-ge v0, v1, :cond_4

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    :cond_4
    invoke-virtual {p3}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_0
.end method
