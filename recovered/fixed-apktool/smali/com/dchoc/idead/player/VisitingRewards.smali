.class public Lcom/dchoc/idead/player/VisitingRewards;
.super Ljava/lang/Object;


# instance fields
.field private mRewardCoins:I

.field private mRewardDuctTape:I

.field private mRewardEnergy:I

.field private mRewardXp:I


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const v0, 0x14913

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->getResourceByteArray(I)Lcom/dchoc/toolkit/DChocByteArray;

    move-result-object v0

    :try_start_0
    invoke-virtual {v0}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    invoke-virtual {v0}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v1

    if-lez v1, :cond_0

    iput v1, p0, Lcom/dchoc/idead/player/VisitingRewards;->mRewardXp:I

    :cond_0
    invoke-virtual {v0}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v1

    if-lez v1, :cond_1

    iput v1, p0, Lcom/dchoc/idead/player/VisitingRewards;->mRewardCoins:I

    :cond_1
    invoke-virtual {v0}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v1

    if-lez v1, :cond_2

    const/4 v1, 0x1

    iput v1, p0, Lcom/dchoc/idead/player/VisitingRewards;->mRewardEnergy:I

    :cond_2
    invoke-virtual {v0}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    if-lez v0, :cond_3

    const/4 v0, 0x1

    iput v0, p0, Lcom/dchoc/idead/player/VisitingRewards;->mRewardDuctTape:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_3
    :goto_0
    return-void

    :catch_0
    move-exception v0

    goto :goto_0
.end method


# virtual methods
.method public addRewards()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/player/VisitingRewards;->mRewardDuctTape:I

    return v0
.end method

.method public getCoinReward()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/player/VisitingRewards;->mRewardCoins:I

    return v0
.end method

.method public getDuctTapeReward()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/player/VisitingRewards;->mRewardDuctTape:I

    return v0
.end method

.method public getEnergyReward()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/player/VisitingRewards;->mRewardEnergy:I

    return v0
.end method

.method public getXpReward()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/player/VisitingRewards;->mRewardXp:I

    return v0
.end method
