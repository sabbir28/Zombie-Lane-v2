.class public Lcom/dchoc/idead/player/DailyRewards;
.super Ljava/lang/Object;


# static fields
.field public static final NUMBER_OF_DAYS:I = 0x5


# instance fields
.field public mRewardAmounts:[I

.field public mRewardTypes:[I


# direct methods
.method public constructor <init>()V
    .locals 9

    const/4 v8, 0x5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-array v0, v8, [I

    iput-object v0, p0, Lcom/dchoc/idead/player/DailyRewards;->mRewardAmounts:[I

    new-array v0, v8, [I

    iput-object v0, p0, Lcom/dchoc/idead/player/DailyRewards;->mRewardTypes:[I

    const v0, 0x1491d

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->getResourceByteArray(I)Lcom/dchoc/toolkit/DChocByteArray;

    move-result-object v0

    :cond_0
    :goto_0
    :try_start_0
    invoke-virtual {v0}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v1

    invoke-virtual {v0}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v2

    invoke-static {v0}, Lcom/dchoc/toolkit/ToolkitHelpers;->readValueList(Lcom/dchoc/toolkit/DChocByteArray;)[[I

    move-result-object v3

    invoke-virtual {v0}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v4

    if-lez v1, :cond_0

    if-gt v1, v8, :cond_0

    const/16 v5, 0x91

    if-ne v2, v5, :cond_1

    const/4 v2, 0x0

    array-length v4, v3

    add-int/lit8 v4, v4, -0x1

    invoke-static {v2, v4}, Lcom/dchoc/toolkit/ToolkitHelpers;->getRandomInt(II)I

    move-result v2

    iget-object v4, p0, Lcom/dchoc/idead/player/DailyRewards;->mRewardTypes:[I

    add-int/lit8 v5, v1, -0x1

    aget-object v6, v3, v2

    const/4 v7, 0x0

    aget v6, v6, v7

    aput v6, v4, v5

    iget-object v4, p0, Lcom/dchoc/idead/player/DailyRewards;->mRewardAmounts:[I

    add-int/lit8 v1, v1, -0x1

    aget-object v2, v3, v2

    const/4 v3, 0x1

    aget v2, v2, v3

    aput v2, v4, v1

    goto :goto_0

    :catch_0
    move-exception v0

    return-void

    :cond_1
    iget-object v3, p0, Lcom/dchoc/idead/player/DailyRewards;->mRewardTypes:[I

    add-int/lit8 v5, v1, -0x1

    aput v2, v3, v5

    iget-object v2, p0, Lcom/dchoc/idead/player/DailyRewards;->mRewardAmounts:[I

    add-int/lit8 v1, v1, -0x1

    aput v4, v2, v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0
.end method


# virtual methods
.method public getRewardAmount(I)I
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/player/DailyRewards;->mRewardAmounts:[I

    aget v0, v0, p1

    return v0
.end method

.method public getRewardType(I)I
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/player/DailyRewards;->mRewardTypes:[I

    aget v0, v0, p1

    return v0
.end method
