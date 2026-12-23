.class public Lcom/dchoc/idead/tuner/ComboDefinition;
.super Ljava/lang/Object;


# instance fields
.field private mLevel:I

.field private mRequiredItems:I

.field private mRewardType:I

.field private mRewards:I


# direct methods
.method public constructor <init>(Lcom/dchoc/toolkit/DChocByteArray;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/EOFException;
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p0, p1}, Lcom/dchoc/idead/tuner/ComboDefinition;->loadData(Lcom/dchoc/toolkit/DChocByteArray;)V

    return-void
.end method


# virtual methods
.method public getLevel()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/tuner/ComboDefinition;->mLevel:I

    return v0
.end method

.method public getRequiredItems()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/tuner/ComboDefinition;->mRequiredItems:I

    return v0
.end method

.method public getRewardType()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/tuner/ComboDefinition;->mRewardType:I

    return v0
.end method

.method public getRewards()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/tuner/ComboDefinition;->mRewards:I

    return v0
.end method

.method protected loadData(Lcom/dchoc/toolkit/DChocByteArray;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/EOFException;
        }
    .end annotation

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/tuner/ComboDefinition;->mLevel:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/tuner/ComboDefinition;->mRequiredItems:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/tuner/ComboDefinition;->mRewards:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/tuner/ComboDefinition;->mRewardType:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    return-void
.end method
