.class public Lcom/dchoc/idead/tuner/LevelDefinition;
.super Ljava/lang/Object;


# instance fields
.field private mCash:I

.field private mCoins:I

.field private mLevel:I

.field private mMaxBrokenBush:S

.field private mMaxEnergyIncrease:S

.field private mMaxGrass:S

.field private mMaxPaper:S

.field private mMaxRubble:S

.field private mMaxTrash:S

.field private mMaxZombie:S

.field private mMaxZombieRabbit:S

.field private mXpLimit:I


# direct methods
.method public constructor <init>(Lcom/dchoc/toolkit/DChocByteArray;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/EOFException;
        }
    .end annotation

    const/4 v0, 0x0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput v0, p0, Lcom/dchoc/idead/tuner/LevelDefinition;->mCash:I

    iput v0, p0, Lcom/dchoc/idead/tuner/LevelDefinition;->mCoins:I

    iput-short v0, p0, Lcom/dchoc/idead/tuner/LevelDefinition;->mMaxEnergyIncrease:S

    invoke-virtual {p0, p1}, Lcom/dchoc/idead/tuner/LevelDefinition;->loadData(Lcom/dchoc/toolkit/DChocByteArray;)V

    return-void
.end method


# virtual methods
.method public getCash()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/tuner/LevelDefinition;->mCash:I

    return v0
.end method

.method public getCoins()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/tuner/LevelDefinition;->mCoins:I

    return v0
.end method

.method public getLevel()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/tuner/LevelDefinition;->mLevel:I

    return v0
.end method

.method public getMaxBrokenBush()I
    .locals 1

    iget-short v0, p0, Lcom/dchoc/idead/tuner/LevelDefinition;->mMaxBrokenBush:S

    return v0
.end method

.method public getMaxEnergyIncrease()I
    .locals 1

    iget-short v0, p0, Lcom/dchoc/idead/tuner/LevelDefinition;->mMaxEnergyIncrease:S

    return v0
.end method

.method public getMaxGrass()I
    .locals 1

    iget-short v0, p0, Lcom/dchoc/idead/tuner/LevelDefinition;->mMaxGrass:S

    return v0
.end method

.method public getMaxPaper()I
    .locals 1

    iget-short v0, p0, Lcom/dchoc/idead/tuner/LevelDefinition;->mMaxPaper:S

    return v0
.end method

.method public getMaxRubble()I
    .locals 1

    iget-short v0, p0, Lcom/dchoc/idead/tuner/LevelDefinition;->mMaxRubble:S

    return v0
.end method

.method public getMaxTrash()I
    .locals 1

    iget-short v0, p0, Lcom/dchoc/idead/tuner/LevelDefinition;->mMaxTrash:S

    return v0
.end method

.method public getMaxZombie()I
    .locals 1

    iget-short v0, p0, Lcom/dchoc/idead/tuner/LevelDefinition;->mMaxZombie:S

    return v0
.end method

.method public getMaxZombieRabbit()I
    .locals 1

    iget-short v0, p0, Lcom/dchoc/idead/tuner/LevelDefinition;->mMaxZombieRabbit:S

    return v0
.end method

.method public getXpLimit()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/tuner/LevelDefinition;->mXpLimit:I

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

    iput v0, p0, Lcom/dchoc/idead/tuner/LevelDefinition;->mLevel:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/tuner/LevelDefinition;->mXpLimit:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    int-to-short v0, v0

    iput-short v0, p0, Lcom/dchoc/idead/tuner/LevelDefinition;->mMaxZombie:S

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    int-to-short v0, v0

    iput-short v0, p0, Lcom/dchoc/idead/tuner/LevelDefinition;->mMaxTrash:S

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    int-to-short v0, v0

    iput-short v0, p0, Lcom/dchoc/idead/tuner/LevelDefinition;->mMaxPaper:S

    const/4 v0, 0x6

    iput-short v0, p0, Lcom/dchoc/idead/tuner/LevelDefinition;->mMaxPaper:S

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    int-to-short v0, v0

    iput-short v0, p0, Lcom/dchoc/idead/tuner/LevelDefinition;->mMaxBrokenBush:S

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    int-to-short v0, v0

    iput-short v0, p0, Lcom/dchoc/idead/tuner/LevelDefinition;->mMaxRubble:S

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    int-to-short v0, v0

    iput-short v0, p0, Lcom/dchoc/idead/tuner/LevelDefinition;->mMaxZombieRabbit:S

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    int-to-short v0, v0

    iput-short v0, p0, Lcom/dchoc/idead/tuner/LevelDefinition;->mMaxGrass:S

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    int-to-short v0, v0

    iput-short v0, p0, Lcom/dchoc/idead/tuner/LevelDefinition;->mMaxEnergyIncrease:S

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/tuner/LevelDefinition;->mCash:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/tuner/LevelDefinition;->mCoins:I

    return-void
.end method
