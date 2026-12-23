.class public Lcom/dchoc/toolkit/ToolkitHelpers;
.super Ljava/lang/Object;


# static fields
.field public static final MIN_RESOURCE_ID:I = 0x20

.field private static smParam:[Ljava/lang/String;

.field private static smParams:[Ljava/lang/String;

.field private static smRandom:Ljava/util/Random;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    new-instance v0, Ljava/util/Random;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-direct {v0, v1, v2}, Ljava/util/Random;-><init>(J)V

    sput-object v0, Lcom/dchoc/toolkit/ToolkitHelpers;->smRandom:Ljava/util/Random;

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    sput-object v0, Lcom/dchoc/toolkit/ToolkitHelpers;->smParam:[Ljava/lang/String;

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/String;

    sput-object v0, Lcom/dchoc/toolkit/ToolkitHelpers;->smParams:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static fastRemove(ILjava/util/Vector;)V
    .locals 2

    invoke-virtual {p1}, Ljava/util/Vector;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    if-eq p0, v0, :cond_0

    invoke-virtual {p1, v0}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p1, v1, p0}, Ljava/util/Vector;->setElementAt(Ljava/lang/Object;I)V

    :cond_0
    invoke-virtual {p1, v0}, Ljava/util/Vector;->removeElementAt(I)V

    return-void
.end method

.method public static fastRemove(Ljava/lang/Object;Ljava/util/Vector;)V
    .locals 2

    invoke-virtual {p1, p0}, Ljava/util/Vector;->indexOf(Ljava/lang/Object;)I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    invoke-static {v0, p1}, Lcom/dchoc/toolkit/ToolkitHelpers;->fastRemove(ILjava/util/Vector;)V

    :cond_0
    return-void
.end method

.method public static formatTime(IZ)Ljava/lang/String;
    .locals 4

    const/4 v3, 0x0

    div-int/lit8 v0, p0, 0x3c

    mul-int/lit8 v1, v0, 0x3c

    sub-int v1, p0, v1

    if-eqz p1, :cond_0

    sget-object v2, Lcom/dchoc/toolkit/ToolkitHelpers;->smParam:[Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    aput-object v0, v2, v3

    const/16 v0, 0x1a

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v0

    sget-object v2, Lcom/dchoc/toolkit/ToolkitHelpers;->smParam:[Ljava/lang/String;

    invoke-static {v0, v2}, Lcom/dchoc/toolkit/Toolkit;->replaceParameters(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sget-object v2, Lcom/dchoc/toolkit/ToolkitHelpers;->smParam:[Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v2, v3

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x1b

    invoke-static {v1}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcom/dchoc/toolkit/ToolkitHelpers;->smParam:[Ljava/lang/String;

    invoke-static {v1, v2}, Lcom/dchoc/toolkit/Toolkit;->replaceParameters(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_0
    return-object v0

    :cond_0
    sget-object v2, Lcom/dchoc/toolkit/ToolkitHelpers;->smParams:[Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    aput-object v0, v2, v3

    sget-object v0, Lcom/dchoc/toolkit/ToolkitHelpers;->smParams:[Ljava/lang/String;

    const/4 v2, 0x1

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v2

    const/16 v0, 0x1e

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lcom/dchoc/toolkit/ToolkitHelpers;->smParams:[Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/dchoc/toolkit/Toolkit;->replaceParameters(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0
.end method

.method public static getRandomFloat()F
    .locals 1

    sget-object v0, Lcom/dchoc/toolkit/ToolkitHelpers;->smRandom:Ljava/util/Random;

    invoke-virtual {v0}, Ljava/util/Random;->nextFloat()F

    move-result v0

    return v0
.end method

.method public static getRandomFloat(FF)F
    .locals 2

    sget-object v0, Lcom/dchoc/toolkit/ToolkitHelpers;->smRandom:Ljava/util/Random;

    invoke-virtual {v0}, Ljava/util/Random;->nextFloat()F

    move-result v0

    sub-float v1, p1, p0

    mul-float/2addr v0, v1

    add-float/2addr v0, p0

    return v0
.end method

.method public static getRandomInt()I
    .locals 1

    sget-object v0, Lcom/dchoc/toolkit/ToolkitHelpers;->smRandom:Ljava/util/Random;

    invoke-virtual {v0}, Ljava/util/Random;->nextInt()I

    move-result v0

    return v0
.end method

.method public static getRandomInt(II)I
    .locals 2

    if-lt p0, p1, :cond_0

    :goto_0
    return p0

    :cond_0
    sget-object v0, Lcom/dchoc/toolkit/ToolkitHelpers;->smRandom:Ljava/util/Random;

    sub-int v1, p1, p0

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/Random;->nextInt(I)I

    move-result v0

    add-int/2addr v0, p0

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result p0

    goto :goto_0
.end method

.method public static parseInt(Ljava/lang/String;I)I
    .locals 1

    :try_start_0
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-result p1

    :goto_0
    return p1

    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method public static parseLong(Ljava/lang/String;J)J
    .locals 1

    :try_start_0
    invoke-static {p0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-result-wide p1

    :goto_0
    return-wide p1

    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method public static readIntArray(Lcom/dchoc/toolkit/DChocByteArray;)[I
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/EOFException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v2

    if-lez v2, :cond_0

    new-array v0, v2, [I

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v2, :cond_1

    invoke-virtual {p0}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v3

    aput v3, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :cond_1
    return-object v0
.end method

.method public static readLong(Lcom/dchoc/toolkit/DChocByteArray;)J
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/EOFException;
        }
    .end annotation

    const-wide v4, 0xffffffffL

    invoke-virtual {p0}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    invoke-virtual {p0}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v1

    int-to-long v2, v0

    and-long/2addr v2, v4

    const/16 v0, 0x20

    shl-long/2addr v2, v0

    int-to-long v0, v1

    and-long/2addr v0, v4

    or-long/2addr v0, v2

    return-wide v0
.end method

.method public static readResourceIDs(Lcom/dchoc/toolkit/DChocByteArray;Z)[I
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/EOFException;
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x0

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v2

    if-lez v2, :cond_1

    new-array v0, v2, [I

    :goto_0
    if-ge v1, v2, :cond_1

    invoke-virtual {p0}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v3

    aput v3, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v2

    const/4 v3, -0x1

    if-ne v2, v3, :cond_2

    :cond_1
    :goto_1
    return-object v0

    :cond_2
    const/4 v0, 0x1

    new-array v0, v0, [I

    aput v2, v0, v1

    goto :goto_1
.end method

.method public static readValueList(Lcom/dchoc/toolkit/DChocByteArray;)[[I
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/EOFException;
        }
    .end annotation

    const/4 v2, 0x0

    invoke-virtual {p0}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v3

    if-lez v3, :cond_0

    const/4 v0, 0x2

    filled-new-array {v3, v0}, [I

    move-result-object v0

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v1, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[I

    move v1, v2

    :goto_0
    if-ge v1, v3, :cond_1

    aget-object v4, v0, v1

    invoke-virtual {p0}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v5

    aput v5, v4, v2

    aget-object v4, v0, v1

    const/4 v5, 0x1

    invoke-virtual {p0}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v6

    aput v6, v4, v5

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    check-cast v0, [[I

    :cond_1
    return-object v0
.end method

.method public static replaceParameter(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    :try_start_0
    const-string v0, "%U"

    invoke-static {p0, v0, p1}, Lcom/dchoc/toolkit/ToolkitHelpers;->replaceSubstring(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object p0

    :goto_0
    return-object p0

    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method private static replaceSubstring(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    invoke-virtual {p0, p1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    if-ltz v0, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v2, 0x0

    invoke-virtual {p0, v2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    add-int/2addr v0, v2

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :cond_0
    return-object p0
.end method

.method public static writeLong(JLcom/dchoc/toolkit/DChocByteArray;)V
    .locals 4

    const-wide v2, 0xffffffffL

    const/16 v0, 0x20

    shr-long v0, p0, v0

    and-long/2addr v0, v2

    long-to-int v0, v0

    and-long v1, p0, v2

    long-to-int v1, v1

    invoke-virtual {p2, v0}, Lcom/dchoc/toolkit/DChocByteArray;->writeInt(I)V

    invoke-virtual {p2, v1}, Lcom/dchoc/toolkit/DChocByteArray;->writeInt(I)V

    return-void
.end method
