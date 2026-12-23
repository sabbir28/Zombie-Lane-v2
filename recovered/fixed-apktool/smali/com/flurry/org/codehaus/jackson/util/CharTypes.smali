.class public final Lcom/flurry/org/codehaus/jackson/util/CharTypes;
.super Ljava/lang/Object;
.source "CharTypes.java"


# static fields
.field private static final HEX_BYTES:[B

.field private static final HEX_CHARS:[C

.field static final sHexValues:[I

.field static final sInputCodes:[I

.field static final sInputCodesComment:[I

.field static final sInputCodesJsNames:[I

.field static final sInputCodesUtf8:[I

.field static final sInputCodesUtf8JsNames:[I

.field static final sOutputEscapes128:[I


# direct methods
.method static constructor <clinit>()V
    .locals 12

    const/16 v11, 0xa

    const/4 v10, -0x1

    const/16 v9, 0x100

    const/16 v8, 0x80

    const/4 v7, 0x0

    const-string v5, "0123456789ABCDEF"

    invoke-virtual {v5}, Ljava/lang/String;->toCharArray()[C

    move-result-object v5

    sput-object v5, Lcom/flurry/org/codehaus/jackson/util/CharTypes;->HEX_CHARS:[C

    sget-object v5, Lcom/flurry/org/codehaus/jackson/util/CharTypes;->HEX_CHARS:[C

    array-length v3, v5

    new-array v5, v3, [B

    sput-object v5, Lcom/flurry/org/codehaus/jackson/util/CharTypes;->HEX_BYTES:[B

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v3, :cond_0

    sget-object v5, Lcom/flurry/org/codehaus/jackson/util/CharTypes;->HEX_BYTES:[B

    sget-object v6, Lcom/flurry/org/codehaus/jackson/util/CharTypes;->HEX_CHARS:[C

    aget-char v6, v6, v2

    int-to-byte v6, v6

    aput-byte v6, v5, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    new-array v4, v9, [I

    const/4 v2, 0x0

    :goto_1
    const/16 v5, 0x20

    if-ge v2, v5, :cond_1

    aput v10, v4, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_1
    const/16 v5, 0x22

    const/4 v6, 0x1

    aput v6, v4, v5

    const/16 v5, 0x5c

    const/4 v6, 0x1

    aput v6, v4, v5

    sput-object v4, Lcom/flurry/org/codehaus/jackson/util/CharTypes;->sInputCodes:[I

    sget-object v5, Lcom/flurry/org/codehaus/jackson/util/CharTypes;->sInputCodes:[I

    array-length v5, v5

    new-array v4, v5, [I

    sget-object v5, Lcom/flurry/org/codehaus/jackson/util/CharTypes;->sInputCodes:[I

    sget-object v6, Lcom/flurry/org/codehaus/jackson/util/CharTypes;->sInputCodes:[I

    array-length v6, v6

    invoke-static {v5, v7, v4, v7, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    const/16 v0, 0x80

    :goto_2
    if-ge v0, v9, :cond_5

    and-int/lit16 v5, v0, 0xe0

    const/16 v6, 0xc0

    if-ne v5, v6, :cond_2

    const/4 v1, 0x2

    :goto_3
    aput v1, v4, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    :cond_2
    and-int/lit16 v5, v0, 0xf0

    const/16 v6, 0xe0

    if-ne v5, v6, :cond_3

    const/4 v1, 0x3

    goto :goto_3

    :cond_3
    and-int/lit16 v5, v0, 0xf8

    const/16 v6, 0xf0

    if-ne v5, v6, :cond_4

    const/4 v1, 0x4

    goto :goto_3

    :cond_4
    const/4 v1, -0x1

    goto :goto_3

    :cond_5
    sput-object v4, Lcom/flurry/org/codehaus/jackson/util/CharTypes;->sInputCodesUtf8:[I

    new-array v4, v9, [I

    invoke-static {v4, v10}, Ljava/util/Arrays;->fill([II)V

    const/16 v2, 0x21

    :goto_4
    if-ge v2, v9, :cond_7

    int-to-char v5, v2

    invoke-static {v5}, Ljava/lang/Character;->isJavaIdentifierPart(C)Z

    move-result v5

    if-eqz v5, :cond_6

    aput v7, v4, v2

    :cond_6
    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    :cond_7
    const/16 v5, 0x40

    aput v7, v4, v5

    const/16 v5, 0x23

    aput v7, v4, v5

    const/16 v5, 0x2a

    aput v7, v4, v5

    const/16 v5, 0x2d

    aput v7, v4, v5

    const/16 v5, 0x2b

    aput v7, v4, v5

    sput-object v4, Lcom/flurry/org/codehaus/jackson/util/CharTypes;->sInputCodesJsNames:[I

    new-array v4, v9, [I

    sget-object v5, Lcom/flurry/org/codehaus/jackson/util/CharTypes;->sInputCodesJsNames:[I

    sget-object v6, Lcom/flurry/org/codehaus/jackson/util/CharTypes;->sInputCodesJsNames:[I

    array-length v6, v6

    invoke-static {v5, v7, v4, v7, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    invoke-static {v4, v8, v8, v7}, Ljava/util/Arrays;->fill([IIII)V

    sput-object v4, Lcom/flurry/org/codehaus/jackson/util/CharTypes;->sInputCodesUtf8JsNames:[I

    new-array v5, v9, [I

    sput-object v5, Lcom/flurry/org/codehaus/jackson/util/CharTypes;->sInputCodesComment:[I

    sget-object v5, Lcom/flurry/org/codehaus/jackson/util/CharTypes;->sInputCodesUtf8:[I

    sget-object v6, Lcom/flurry/org/codehaus/jackson/util/CharTypes;->sInputCodesComment:[I

    invoke-static {v5, v8, v6, v8, v8}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    sget-object v5, Lcom/flurry/org/codehaus/jackson/util/CharTypes;->sInputCodesComment:[I

    const/16 v6, 0x20

    invoke-static {v5, v7, v6, v10}, Ljava/util/Arrays;->fill([IIII)V

    sget-object v5, Lcom/flurry/org/codehaus/jackson/util/CharTypes;->sInputCodesComment:[I

    const/16 v6, 0x9

    aput v7, v5, v6

    sget-object v5, Lcom/flurry/org/codehaus/jackson/util/CharTypes;->sInputCodesComment:[I

    aput v11, v5, v11

    sget-object v5, Lcom/flurry/org/codehaus/jackson/util/CharTypes;->sInputCodesComment:[I

    const/16 v6, 0xd

    const/16 v7, 0xd

    aput v7, v5, v6

    sget-object v5, Lcom/flurry/org/codehaus/jackson/util/CharTypes;->sInputCodesComment:[I

    const/16 v6, 0x2a

    const/16 v7, 0x2a

    aput v7, v5, v6

    new-array v4, v8, [I

    const/4 v2, 0x0

    :goto_5
    const/16 v5, 0x20

    if-ge v2, v5, :cond_8

    aput v10, v4, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_5

    :cond_8
    const/16 v5, 0x22

    const/16 v6, 0x22

    aput v6, v4, v5

    const/16 v5, 0x5c

    const/16 v6, 0x5c

    aput v6, v4, v5

    const/16 v5, 0x8

    const/16 v6, 0x62

    aput v6, v4, v5

    const/16 v5, 0x9

    const/16 v6, 0x74

    aput v6, v4, v5

    const/16 v5, 0xc

    const/16 v6, 0x66

    aput v6, v4, v5

    const/16 v5, 0x6e

    aput v5, v4, v11

    const/16 v5, 0xd

    const/16 v6, 0x72

    aput v6, v4, v5

    sput-object v4, Lcom/flurry/org/codehaus/jackson/util/CharTypes;->sOutputEscapes128:[I

    new-array v5, v8, [I

    sput-object v5, Lcom/flurry/org/codehaus/jackson/util/CharTypes;->sHexValues:[I

    sget-object v5, Lcom/flurry/org/codehaus/jackson/util/CharTypes;->sHexValues:[I

    invoke-static {v5, v10}, Ljava/util/Arrays;->fill([II)V

    const/4 v2, 0x0

    :goto_6
    if-ge v2, v11, :cond_9

    sget-object v5, Lcom/flurry/org/codehaus/jackson/util/CharTypes;->sHexValues:[I

    add-int/lit8 v6, v2, 0x30

    aput v2, v5, v6

    add-int/lit8 v2, v2, 0x1

    goto :goto_6

    :cond_9
    const/4 v2, 0x0

    :goto_7
    const/4 v5, 0x6

    if-ge v2, v5, :cond_a

    sget-object v5, Lcom/flurry/org/codehaus/jackson/util/CharTypes;->sHexValues:[I

    add-int/lit8 v6, v2, 0x61

    add-int/lit8 v7, v2, 0xa

    aput v7, v5, v6

    sget-object v5, Lcom/flurry/org/codehaus/jackson/util/CharTypes;->sHexValues:[I

    add-int/lit8 v6, v2, 0x41

    add-int/lit8 v7, v2, 0xa

    aput v7, v5, v6

    add-int/lit8 v2, v2, 0x1

    goto :goto_7

    :cond_a
    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static appendQuoted(Ljava/lang/StringBuilder;Ljava/lang/String;)V
    .locals 10

    const/16 v9, 0x30

    sget-object v2, Lcom/flurry/org/codehaus/jackson/util/CharTypes;->sOutputEscapes128:[I

    array-length v3, v2

    const/4 v4, 0x0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v5

    :goto_0
    if-ge v4, v5, :cond_3

    invoke-virtual {p1, v4}, Ljava/lang/String;->charAt(I)C

    move-result v0

    if-ge v0, v3, :cond_0

    aget v7, v2, v0

    if-nez v7, :cond_1

    :cond_0
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :goto_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_1
    const/16 v7, 0x5c

    invoke-virtual {p0, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    aget v1, v2, v0

    if-gez v1, :cond_2

    const/16 v7, 0x75

    invoke-virtual {p0, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v7, v1, 0x1

    neg-int v6, v7

    sget-object v7, Lcom/flurry/org/codehaus/jackson/util/CharTypes;->HEX_CHARS:[C

    shr-int/lit8 v8, v6, 0x4

    aget-char v7, v7, v8

    invoke-virtual {p0, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    sget-object v7, Lcom/flurry/org/codehaus/jackson/util/CharTypes;->HEX_CHARS:[C

    and-int/lit8 v8, v6, 0xf

    aget-char v7, v7, v8

    invoke-virtual {p0, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_1

    :cond_2
    int-to-char v7, v1

    invoke-virtual {p0, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_1

    :cond_3
    return-void
.end method

.method public static charToHex(I)I
    .locals 1

    const/16 v0, 0x7f

    if-le p0, v0, :cond_0

    const/4 v0, -0x1

    :goto_0
    return v0

    :cond_0
    sget-object v0, Lcom/flurry/org/codehaus/jackson/util/CharTypes;->sHexValues:[I

    aget v0, v0, p0

    goto :goto_0
.end method

.method public static copyHexBytes()[B
    .locals 1

    sget-object v0, Lcom/flurry/org/codehaus/jackson/util/CharTypes;->HEX_BYTES:[B

    invoke-virtual {v0}, [B->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    check-cast v0, [B

    return-object v0
.end method

.method public static copyHexChars()[C
    .locals 1

    sget-object v0, Lcom/flurry/org/codehaus/jackson/util/CharTypes;->HEX_CHARS:[C

    invoke-virtual {v0}, [C->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [C

    check-cast v0, [C

    return-object v0
.end method

.method public static final get7BitOutputEscapes()[I
    .locals 1

    sget-object v0, Lcom/flurry/org/codehaus/jackson/util/CharTypes;->sOutputEscapes128:[I

    return-object v0
.end method

.method public static final getInputCodeComment()[I
    .locals 1

    sget-object v0, Lcom/flurry/org/codehaus/jackson/util/CharTypes;->sInputCodesComment:[I

    return-object v0
.end method

.method public static final getInputCodeLatin1()[I
    .locals 1

    sget-object v0, Lcom/flurry/org/codehaus/jackson/util/CharTypes;->sInputCodes:[I

    return-object v0
.end method

.method public static final getInputCodeLatin1JsNames()[I
    .locals 1

    sget-object v0, Lcom/flurry/org/codehaus/jackson/util/CharTypes;->sInputCodesJsNames:[I

    return-object v0
.end method

.method public static final getInputCodeUtf8()[I
    .locals 1

    sget-object v0, Lcom/flurry/org/codehaus/jackson/util/CharTypes;->sInputCodesUtf8:[I

    return-object v0
.end method

.method public static final getInputCodeUtf8JsNames()[I
    .locals 1

    sget-object v0, Lcom/flurry/org/codehaus/jackson/util/CharTypes;->sInputCodesUtf8JsNames:[I

    return-object v0
.end method
