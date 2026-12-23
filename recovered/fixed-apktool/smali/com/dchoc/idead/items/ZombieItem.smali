.class public Lcom/dchoc/idead/items/ZombieItem;
.super Lcom/dchoc/idead/items/DestructibleItem;


# static fields
.field public static final ZOMBIE_GFX_ANIMATIONS:[I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x6

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Lcom/dchoc/idead/items/ZombieItem;->ZOMBIE_GFX_ANIMATIONS:[I

    return-void

    nop

    :array_0
    .array-data 4
        0x1032e
        0x1032e
        0x1032e
        0x103e4
        0x103e4
        0x103e4
    .end array-data
.end method

.method public constructor <init>(Lcom/dchoc/toolkit/DChocByteArray;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/EOFException;
        }
    .end annotation

    invoke-direct {p0, p1}, Lcom/dchoc/idead/items/DestructibleItem;-><init>(Lcom/dchoc/toolkit/DChocByteArray;)V

    return-void
.end method


# virtual methods
.method protected loadData(Lcom/dchoc/toolkit/DChocByteArray;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/EOFException;
        }
    .end annotation

    invoke-super {p0, p1}, Lcom/dchoc/idead/items/DestructibleItem;->loadData(Lcom/dchoc/toolkit/DChocByteArray;)V

    iget-object v0, p0, Lcom/dchoc/idead/items/ZombieItem;->mAnimationIDs:[I

    if-nez v0, :cond_0

    :goto_0
    return-void

    :cond_0
    iget-object v0, p0, Lcom/dchoc/idead/items/ZombieItem;->mAnimationIDs:[I

    array-length v0, v0

    sget-object v1, Lcom/dchoc/idead/items/ZombieItem;->ZOMBIE_GFX_ANIMATIONS:[I

    array-length v1, v1

    add-int/2addr v0, v1

    new-array v1, v0, [I

    const/4 v0, 0x0

    :goto_1
    array-length v2, v1

    if-ge v0, v2, :cond_2

    iget-object v2, p0, Lcom/dchoc/idead/items/ZombieItem;->mAnimationIDs:[I

    array-length v2, v2

    if-ge v0, v2, :cond_1

    iget-object v2, p0, Lcom/dchoc/idead/items/ZombieItem;->mAnimationIDs:[I

    aget v2, v2, v0

    aput v2, v1, v0

    :goto_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_1
    sget-object v2, Lcom/dchoc/idead/items/ZombieItem;->ZOMBIE_GFX_ANIMATIONS:[I

    iget-object v3, p0, Lcom/dchoc/idead/items/ZombieItem;->mAnimationIDs:[I

    array-length v3, v3

    sub-int v3, v0, v3

    aget v2, v2, v3

    aput v2, v1, v0

    goto :goto_2

    :cond_2
    iput-object v1, p0, Lcom/dchoc/idead/items/ZombieItem;->mAnimationIDs:[I

    goto :goto_0
.end method
