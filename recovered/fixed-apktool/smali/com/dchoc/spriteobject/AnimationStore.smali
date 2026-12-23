.class public Lcom/dchoc/spriteobject/AnimationStore;
.super Ljava/lang/Object;


# static fields
.field private static final HASHTABLE_SIZE:I = 0x2a1

.field public static final LOOP_OFF:I = 0x0

.field public static final LOOP_ON:I = 0x1

.field private static singleton:Lcom/dchoc/spriteobject/AnimationStore;


# instance fields
.field private mCurrentResourcesIDs:[I

.field private mHashTableForSprites:Lcom/dchoc/spriteobject/FastHashTable;

.field private mLoadingIndex:I


# direct methods
.method private constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lcom/dchoc/spriteobject/AnimationStore;->mLoadingIndex:I

    new-instance v0, Lcom/dchoc/spriteobject/FastHashTable;

    const/16 v1, 0x2a1

    invoke-direct {v0, v1}, Lcom/dchoc/spriteobject/FastHashTable;-><init>(I)V

    iput-object v0, p0, Lcom/dchoc/spriteobject/AnimationStore;->mHashTableForSprites:Lcom/dchoc/spriteobject/FastHashTable;

    return-void
.end method

.method public static getInstance()Lcom/dchoc/spriteobject/AnimationStore;
    .locals 1

    sget-object v0, Lcom/dchoc/spriteobject/AnimationStore;->singleton:Lcom/dchoc/spriteobject/AnimationStore;

    if-nez v0, :cond_0

    new-instance v0, Lcom/dchoc/spriteobject/AnimationStore;

    invoke-direct {v0}, Lcom/dchoc/spriteobject/AnimationStore;-><init>()V

    sput-object v0, Lcom/dchoc/spriteobject/AnimationStore;->singleton:Lcom/dchoc/spriteobject/AnimationStore;

    :cond_0
    sget-object v0, Lcom/dchoc/spriteobject/AnimationStore;->singleton:Lcom/dchoc/spriteobject/AnimationStore;

    return-object v0
.end method

.method private loadSpriteObject(I)V
    .locals 3

    const/4 v0, -0x1

    if-eq p1, v0, :cond_1

    iget-object v0, p0, Lcom/dchoc/spriteobject/AnimationStore;->mHashTableForSprites:Lcom/dchoc/spriteobject/FastHashTable;

    if-nez v0, :cond_0

    new-instance v0, Lcom/dchoc/spriteobject/FastHashTable;

    const/16 v1, 0x2a1

    invoke-direct {v0, v1}, Lcom/dchoc/spriteobject/FastHashTable;-><init>(I)V

    iput-object v0, p0, Lcom/dchoc/spriteobject/AnimationStore;->mHashTableForSprites:Lcom/dchoc/spriteobject/FastHashTable;

    :cond_0
    iget-object v0, p0, Lcom/dchoc/spriteobject/AnimationStore;->mHashTableForSprites:Lcom/dchoc/spriteobject/FastHashTable;

    invoke-virtual {v0, p1}, Lcom/dchoc/spriteobject/FastHashTable;->get(I)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_1

    new-instance v0, Lcom/dchoc/spriteobject/SpriteObject;

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-static {p1, v1, v2}, Lcom/dchoc/spriteobject/DavinciUtilities;->loadAnimation(IZI)Lcom/dchoc/spriteobject/Animation;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;-><init>(Lcom/dchoc/spriteobject/Animation;)V

    iget-object v1, p0, Lcom/dchoc/spriteobject/AnimationStore;->mHashTableForSprites:Lcom/dchoc/spriteobject/FastHashTable;

    invoke-virtual {v1, p1, v0}, Lcom/dchoc/spriteobject/FastHashTable;->put(ILjava/lang/Object;)V

    :cond_1
    return-void
.end method

.method private test()V
    .locals 1

    iget-object v0, p0, Lcom/dchoc/spriteobject/AnimationStore;->mHashTableForSprites:Lcom/dchoc/spriteobject/FastHashTable;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/FastHashTable;->test()V

    return-void
.end method


# virtual methods
.method public addDescriptors([I)V
    .locals 5

    const/4 v1, 0x0

    iget-object v0, p0, Lcom/dchoc/spriteobject/AnimationStore;->mCurrentResourcesIDs:[I

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/spriteobject/AnimationStore;->mCurrentResourcesIDs:[I

    array-length v0, v0

    if-nez v0, :cond_1

    :cond_0
    :goto_0
    iput-object p1, p0, Lcom/dchoc/spriteobject/AnimationStore;->mCurrentResourcesIDs:[I

    iput v1, p0, Lcom/dchoc/spriteobject/AnimationStore;->mLoadingIndex:I

    return-void

    :cond_1
    iget-object v0, p0, Lcom/dchoc/spriteobject/AnimationStore;->mCurrentResourcesIDs:[I

    array-length v0, v0

    array-length v2, p1

    add-int/2addr v0, v2

    new-array v2, v0, [I

    move v0, v1

    :goto_1
    iget-object v3, p0, Lcom/dchoc/spriteobject/AnimationStore;->mCurrentResourcesIDs:[I

    array-length v3, v3

    if-ge v0, v3, :cond_2

    iget-object v3, p0, Lcom/dchoc/spriteobject/AnimationStore;->mCurrentResourcesIDs:[I

    aget v3, v3, v0

    aput v3, v2, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_2
    move v0, v1

    :goto_2
    array-length v3, p1

    if-ge v0, v3, :cond_3

    iget-object v3, p0, Lcom/dchoc/spriteobject/AnimationStore;->mCurrentResourcesIDs:[I

    array-length v3, v3

    add-int/2addr v3, v0

    aget v4, p1, v0

    aput v4, v2, v3

    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    :cond_3
    move-object p1, v2

    goto :goto_0
.end method

.method public freeAnimation(I)V
    .locals 2

    const/4 v0, -0x1

    if-ne p1, v0, :cond_0

    :goto_0
    return-void

    :cond_0
    iget-object v0, p0, Lcom/dchoc/spriteobject/AnimationStore;->mHashTableForSprites:Lcom/dchoc/spriteobject/FastHashTable;

    const/4 v1, 0x1

    invoke-virtual {v0, p1, v1}, Lcom/dchoc/spriteobject/FastHashTable;->releaseObject(IZ)V

    goto :goto_0
.end method

.method public get(I)Lcom/dchoc/spriteobject/SpriteObject;
    .locals 1

    const/4 v0, -0x1

    if-eq p1, v0, :cond_1

    iget-object v0, p0, Lcom/dchoc/spriteobject/AnimationStore;->mHashTableForSprites:Lcom/dchoc/spriteobject/FastHashTable;

    invoke-virtual {v0, p1}, Lcom/dchoc/spriteobject/FastHashTable;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/spriteobject/SpriteObject;

    if-nez v0, :cond_0

    invoke-direct {p0, p1}, Lcom/dchoc/spriteobject/AnimationStore;->loadSpriteObject(I)V

    iget-object v0, p0, Lcom/dchoc/spriteobject/AnimationStore;->mHashTableForSprites:Lcom/dchoc/spriteobject/FastHashTable;

    invoke-virtual {v0, p1}, Lcom/dchoc/spriteobject/FastHashTable;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/spriteobject/SpriteObject;

    :cond_0
    :goto_0
    return-object v0

    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public get(IZ)Lcom/dchoc/spriteobject/SpriteObject;
    .locals 2

    invoke-virtual {p0, p1}, Lcom/dchoc/spriteobject/AnimationStore;->get(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v1

    if-eqz v1, :cond_0

    if-eqz p2, :cond_1

    const/4 v0, -0x1

    :goto_0
    invoke-virtual {v1, v0}, Lcom/dchoc/spriteobject/SpriteObject;->setLooping(I)V

    :cond_0
    return-object v1

    :cond_1
    const/4 v0, 0x1

    goto :goto_0
.end method

.method public isAnimationLoaded(I)Z
    .locals 1

    iget-object v0, p0, Lcom/dchoc/spriteobject/AnimationStore;->mHashTableForSprites:Lcom/dchoc/spriteobject/FastHashTable;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/spriteobject/AnimationStore;->mHashTableForSprites:Lcom/dchoc/spriteobject/FastHashTable;

    invoke-virtual {v0, p1}, Lcom/dchoc/spriteobject/FastHashTable;->get(I)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public loadNextDescriptor(I)V
    .locals 3

    iget-object v0, p0, Lcom/dchoc/spriteobject/AnimationStore;->mCurrentResourcesIDs:[I

    if-nez v0, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    iget v0, p0, Lcom/dchoc/spriteobject/AnimationStore;->mLoadingIndex:I

    if-nez v0, :cond_2

    invoke-virtual {p0}, Lcom/dchoc/spriteobject/AnimationStore;->sortDescriptors()V

    :cond_2
    const/16 v0, 0x64

    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result v0

    iget-object v1, p0, Lcom/dchoc/spriteobject/AnimationStore;->mCurrentResourcesIDs:[I

    array-length v1, v1

    mul-int/2addr v0, v1

    div-int/lit8 v0, v0, 0x64

    :goto_1
    iget v1, p0, Lcom/dchoc/spriteobject/AnimationStore;->mLoadingIndex:I

    if-ge v1, v0, :cond_4

    iget-object v1, p0, Lcom/dchoc/spriteobject/AnimationStore;->mCurrentResourcesIDs:[I

    iget v2, p0, Lcom/dchoc/spriteobject/AnimationStore;->mLoadingIndex:I

    aget v1, v1, v2

    const/4 v2, -0x1

    if-eq v1, v2, :cond_3

    iget-object v1, p0, Lcom/dchoc/spriteobject/AnimationStore;->mCurrentResourcesIDs:[I

    iget v2, p0, Lcom/dchoc/spriteobject/AnimationStore;->mLoadingIndex:I

    aget v1, v1, v2

    invoke-direct {p0, v1}, Lcom/dchoc/spriteobject/AnimationStore;->loadSpriteObject(I)V

    :cond_3
    iget v1, p0, Lcom/dchoc/spriteobject/AnimationStore;->mLoadingIndex:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/dchoc/spriteobject/AnimationStore;->mLoadingIndex:I

    goto :goto_1

    :cond_4
    iget v0, p0, Lcom/dchoc/spriteobject/AnimationStore;->mLoadingIndex:I

    iget-object v1, p0, Lcom/dchoc/spriteobject/AnimationStore;->mCurrentResourcesIDs:[I

    array-length v1, v1

    if-lt v0, v1, :cond_0

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/dchoc/spriteobject/AnimationStore;->mCurrentResourcesIDs:[I

    goto :goto_0
.end method

.method public releaseAll()V
    .locals 3

    const/4 v2, 0x0

    iget-object v0, p0, Lcom/dchoc/spriteobject/AnimationStore;->mHashTableForSprites:Lcom/dchoc/spriteobject/FastHashTable;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/dchoc/spriteobject/FastHashTable;->reset(Z)V

    iput-object v2, p0, Lcom/dchoc/spriteobject/AnimationStore;->mHashTableForSprites:Lcom/dchoc/spriteobject/FastHashTable;

    iput-object v2, p0, Lcom/dchoc/spriteobject/AnimationStore;->mCurrentResourcesIDs:[I

    sput-object v2, Lcom/dchoc/spriteobject/AnimationStore;->singleton:Lcom/dchoc/spriteobject/AnimationStore;

    return-void
.end method

.method public sortDescriptors()V
    .locals 6

    iget-object v0, p0, Lcom/dchoc/spriteobject/AnimationStore;->mCurrentResourcesIDs:[I

    array-length v0, v0

    shr-int/lit8 v0, v0, 0x2

    move v1, v0

    :goto_0
    if-lez v1, :cond_2

    iget-object v0, p0, Lcom/dchoc/spriteobject/AnimationStore;->mCurrentResourcesIDs:[I

    array-length v0, v0

    add-int/lit8 v0, v0, -0x2

    :goto_1
    if-lez v0, :cond_1

    iget-object v2, p0, Lcom/dchoc/spriteobject/AnimationStore;->mCurrentResourcesIDs:[I

    aget v2, v2, v0

    iget-object v3, p0, Lcom/dchoc/spriteobject/AnimationStore;->mCurrentResourcesIDs:[I

    add-int/lit8 v4, v0, 0x1

    aget v3, v3, v4

    if-le v2, v3, :cond_0

    iget-object v2, p0, Lcom/dchoc/spriteobject/AnimationStore;->mCurrentResourcesIDs:[I

    add-int/lit8 v3, v0, 0x1

    aget v2, v2, v3

    iget-object v3, p0, Lcom/dchoc/spriteobject/AnimationStore;->mCurrentResourcesIDs:[I

    add-int/lit8 v4, v0, 0x1

    iget-object v5, p0, Lcom/dchoc/spriteobject/AnimationStore;->mCurrentResourcesIDs:[I

    aget v5, v5, v0

    aput v5, v3, v4

    iget-object v3, p0, Lcom/dchoc/spriteobject/AnimationStore;->mCurrentResourcesIDs:[I

    aput v2, v3, v0

    add-int/lit8 v0, v0, -0x2

    :cond_0
    add-int/lit8 v0, v0, -0x1

    goto :goto_1

    :cond_1
    add-int/lit8 v0, v1, -0x1

    move v1, v0

    goto :goto_0

    :cond_2
    return-void
.end method
