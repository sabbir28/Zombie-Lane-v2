.class public Lcom/dchoc/idead/items/GiftItem;
.super Lcom/dchoc/idead/items/Item;


# instance fields
.field private mCreatesAmount:I

.field private mCreatesID:I

.field private mCreatesType:I

.field private mDailyLimit:I

.field private mGiftBack:Z

.field private mGiftable:Z

.field private mInbox:I

.field private mRequiredLevel:I

.field private mRequiredMission:I

.field private mVisibleOnGiftPage:Z


# direct methods
.method protected constructor <init>(Lcom/dchoc/toolkit/DChocByteArray;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/EOFException;
        }
    .end annotation

    invoke-direct {p0}, Lcom/dchoc/idead/items/Item;-><init>()V

    const/16 v0, 0x775

    iput v0, p0, Lcom/dchoc/idead/items/GiftItem;->mType:I

    invoke-virtual {p0, p1}, Lcom/dchoc/idead/items/GiftItem;->loadData(Lcom/dchoc/toolkit/DChocByteArray;)V

    return-void
.end method


# virtual methods
.method public getCreatesAmount()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/items/GiftItem;->mCreatesAmount:I

    return v0
.end method

.method public getCreatesID()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/items/GiftItem;->mCreatesID:I

    return v0
.end method

.method public getCreatesType()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/items/GiftItem;->mCreatesType:I

    return v0
.end method

.method public getDailyLimit()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/items/GiftItem;->mDailyLimit:I

    return v0
.end method

.method public getInbox()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/items/GiftItem;->mInbox:I

    return v0
.end method

.method public getRequiredLevel()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/items/GiftItem;->mRequiredLevel:I

    return v0
.end method

.method public getRequiredMission()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/items/GiftItem;->mRequiredMission:I

    return v0
.end method

.method public isGiftBack()Z
    .locals 1

    iget-boolean v0, p0, Lcom/dchoc/idead/items/GiftItem;->mGiftBack:Z

    return v0
.end method

.method public isGiftable()Z
    .locals 1

    iget-boolean v0, p0, Lcom/dchoc/idead/items/GiftItem;->mGiftable:Z

    return v0
.end method

.method public isLockedByLevel()Z
    .locals 2

    iget v0, p0, Lcom/dchoc/idead/items/GiftItem;->mRequiredLevel:I

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v1

    if-le v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isLockedByMission()Z
    .locals 2

    const/4 v0, 0x0

    iget v1, p0, Lcom/dchoc/idead/items/GiftItem;->mRequiredMission:I

    invoke-static {v1}, Lcom/dchoc/idead/missions/MissionManager;->getMission(I)Lcom/dchoc/idead/missions/Mission;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Lcom/dchoc/idead/missions/Mission;->isCompleted()Z

    move-result v1

    if-eqz v1, :cond_1

    :cond_0
    :goto_0
    return v0

    :cond_1
    iget v1, p0, Lcom/dchoc/idead/items/GiftItem;->mRequiredMission:I

    invoke-static {v1}, Lcom/dchoc/idead/missions/MissionManager;->isActive(I)Z

    move-result v1

    if-nez v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0
.end method

.method public isVisibleOnGiftPage()Z
    .locals 1

    iget-boolean v0, p0, Lcom/dchoc/idead/items/GiftItem;->mVisibleOnGiftPage:Z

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

    iput v0, p0, Lcom/dchoc/idead/items/GiftItem;->mID:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/items/GiftItem;->mTitle:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/items/GiftItem;->mDescription:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/items/GiftItem;->mInbox:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/items/GiftItem;->mCreatesType:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/items/GiftItem;->mCreatesID:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/items/GiftItem;->mCreatesAmount:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/items/GiftItem;->mRequiredLevel:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/items/GiftItem;->mRequiredMission:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/items/GiftItem;->mDailyLimit:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readBoolean()Z

    move-result v0

    iput-boolean v0, p0, Lcom/dchoc/idead/items/GiftItem;->mVisibleOnGiftPage:Z

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readBoolean()Z

    move-result v0

    iput-boolean v0, p0, Lcom/dchoc/idead/items/GiftItem;->mGiftable:Z

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readBoolean()Z

    move-result v0

    iput-boolean v0, p0, Lcom/dchoc/idead/items/GiftItem;->mGiftBack:Z

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/items/GiftItem;->mIconAnimationID:I

    return-void
.end method
