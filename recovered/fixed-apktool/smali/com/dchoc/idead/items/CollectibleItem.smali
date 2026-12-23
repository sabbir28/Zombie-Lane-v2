.class public Lcom/dchoc/idead/items/CollectibleItem;
.super Lcom/dchoc/idead/items/Item;


# static fields
.field public static final SUBTYPE_COMMON:I = 0x7d1

.field public static final SUBTYPE_INVALID:I = -0x1

.field public static final SUBTYPE_PARTS:I = 0x7dc

.field public static final SUBTYPE_RARE:I = 0x7cd

.field public static final SUBTYPE_UNCOMMON:I = 0x7cf

.field public static final SUBTYPE_UPGRADES:I = 0x7e6


# instance fields
.field private mPackagedItems:[[I

.field private mRequiredMission:I


# direct methods
.method public constructor <init>(Lcom/dchoc/toolkit/DChocByteArray;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/EOFException;
        }
    .end annotation

    invoke-direct {p0}, Lcom/dchoc/idead/items/Item;-><init>()V

    const/16 v0, 0x2f

    iput v0, p0, Lcom/dchoc/idead/items/CollectibleItem;->mType:I

    invoke-virtual {p0, p1}, Lcom/dchoc/idead/items/CollectibleItem;->loadData(Lcom/dchoc/toolkit/DChocByteArray;)V

    return-void
.end method


# virtual methods
.method public getPackagedItems()[[I
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/items/CollectibleItem;->mPackagedItems:[[I

    return-object v0
.end method

.method public getRequiredMission()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/items/CollectibleItem;->mRequiredMission:I

    return v0
.end method

.method public hasPackagedItems()Z
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/items/CollectibleItem;->mPackagedItems:[[I

    if-eqz v0, :cond_0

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

    iget v1, p0, Lcom/dchoc/idead/items/CollectibleItem;->mRequiredMission:I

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
    iget v1, p0, Lcom/dchoc/idead/items/CollectibleItem;->mRequiredMission:I

    invoke-static {v1}, Lcom/dchoc/idead/missions/MissionManager;->isActive(I)Z

    move-result v1

    if-nez v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0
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

    iput v0, p0, Lcom/dchoc/idead/items/CollectibleItem;->mID:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/items/CollectibleItem;->mTitle:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/items/CollectibleItem;->mDescription:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/items/CollectibleItem;->mSubType:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/items/CollectibleItem;->mPrice:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/items/CollectibleItem;->mCurrency:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readBoolean()Z

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/items/CollectibleItem;->mIconAnimationID:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/items/CollectibleItem;->mRequiredMission:I

    invoke-static {p1}, Lcom/dchoc/toolkit/ToolkitHelpers;->readValueList(Lcom/dchoc/toolkit/DChocByteArray;)[[I

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/idead/items/CollectibleItem;->mPackagedItems:[[I

    return-void
.end method
