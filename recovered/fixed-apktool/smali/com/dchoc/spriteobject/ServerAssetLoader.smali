.class public Lcom/dchoc/spriteobject/ServerAssetLoader;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/dchoc/spriteobject/ServerAssetListener;


# static fields
.field private static smEnabled:Z

.field private static smInstance:Lcom/dchoc/spriteobject/ServerAssetLoader;

.field private static smLoadingIndex:I

.field private static smLoadingQueue:[Lcom/dchoc/spriteobject/ServerBundle;

.field private static smPrioIndex:I


# instance fields
.field private mLoadingStopped:Z

.field private mSomeFailed:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x1

    sput-boolean v0, Lcom/dchoc/spriteobject/ServerAssetLoader;->smEnabled:Z

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean v0, p0, Lcom/dchoc/spriteobject/ServerAssetLoader;->mSomeFailed:Z

    iput-boolean v0, p0, Lcom/dchoc/spriteobject/ServerAssetLoader;->mLoadingStopped:Z

    return-void
.end method

.method public static init()V
    .locals 10

    const/4 v1, 0x0

    invoke-static {}, Lcom/dchoc/iphonewrappers/DeviceWrapper;->useHDGraphics()Z

    move-result v0

    if-nez v0, :cond_0

    sput-boolean v1, Lcom/dchoc/spriteobject/ServerAssetLoader;->smEnabled:Z

    :goto_0
    return-void

    :cond_0
    invoke-static {}, Lcom/dchoc/spriteobject/AssetServerConnectionVerifier;->getInstance()Lcom/dchoc/spriteobject/AssetServerConnectionVerifier;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/AssetServerConnectionVerifier;->testConnection()Z

    move-result v0

    if-nez v0, :cond_1

    sput-boolean v1, Lcom/dchoc/spriteobject/ServerAssetLoader;->smEnabled:Z

    goto :goto_0

    :cond_1
    new-instance v0, Lcom/dchoc/spriteobject/ServerAssetLoader;

    invoke-direct {v0}, Lcom/dchoc/spriteobject/ServerAssetLoader;-><init>()V

    sput-object v0, Lcom/dchoc/spriteobject/ServerAssetLoader;->smInstance:Lcom/dchoc/spriteobject/ServerAssetLoader;

    const v0, 0x14904

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->getResourceByteArray(I)Lcom/dchoc/toolkit/DChocByteArray;

    move-result-object v3

    :try_start_0
    invoke-virtual {v3}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    new-array v0, v0, [Lcom/dchoc/spriteobject/ServerBundle;

    sput-object v0, Lcom/dchoc/spriteobject/ServerAssetLoader;->smLoadingQueue:[Lcom/dchoc/spriteobject/ServerBundle;

    move v2, v1

    :goto_1
    sget-object v0, Lcom/dchoc/spriteobject/ServerAssetLoader;->smLoadingQueue:[Lcom/dchoc/spriteobject/ServerBundle;

    array-length v0, v0

    if-ge v2, v0, :cond_3

    invoke-virtual {v3}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v4

    invoke-virtual {v3}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    invoke-virtual {v3}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    const v5, 0xf4242

    new-array v6, v0, [I

    array-length v0, v6

    add-int/lit8 v0, v0, 0x1

    new-array v7, v0, [Ljava/lang/String;

    array-length v0, v7

    add-int/lit8 v0, v0, -0x1

    const-string v8, "0"

    aput-object v8, v7, v0

    move v0, v1

    :goto_2
    array-length v8, v6

    if-ge v0, v8, :cond_2

    add-int/lit8 v8, v0, 0x1

    aput v8, v6, v0

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    aget v9, v6, v0

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, ".png"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    aput-object v8, v7, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    :cond_2
    invoke-static {v5}, Lcom/dchoc/spriteobject/DavinciUtilities;->getVersionText(I)Ljava/lang/String;

    move-result-object v0

    sget-object v5, Lcom/dchoc/spriteobject/ServerAssetLoader;->smLoadingQueue:[Lcom/dchoc/spriteobject/ServerBundle;

    new-instance v8, Lcom/dchoc/spriteobject/ServerBundle;

    invoke-direct {v8, v4, v0, v7}, Lcom/dchoc/spriteobject/ServerBundle;-><init>(ILjava/lang/String;[Ljava/lang/String;)V

    aput-object v8, v5, v2

    sget-object v0, Lcom/dchoc/spriteobject/ServerAssetLoader;->smLoadingQueue:[Lcom/dchoc/spriteobject/ServerBundle;

    aget-object v0, v0, v2

    sget-object v5, Lcom/dchoc/spriteobject/ServerAssetLoader;->smInstance:Lcom/dchoc/spriteobject/ServerAssetLoader;

    invoke-virtual {v0, v5}, Lcom/dchoc/spriteobject/ServerBundle;->addListener(Lcom/dchoc/spriteobject/ServerAssetListener;)V

    invoke-static {v4, v6}, Lcom/dchoc/spriteobject/DavinciUtilities;->setServerTextureData(I[I)V
    :try_end_0
    .catch Ljava/io/EOFException; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_1

    :catch_0
    move-exception v0

    :cond_3
    sget-object v0, Lcom/dchoc/spriteobject/ServerAssetLoader;->smInstance:Lcom/dchoc/spriteobject/ServerAssetLoader;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/ServerAssetLoader;->loadNextBundle()V

    goto/16 :goto_0
.end method

.method public static prioritizeResource(I)V
    .locals 5

    sget v0, Lcom/dchoc/spriteobject/ServerAssetLoader;->smPrioIndex:I

    :goto_0
    sget-object v1, Lcom/dchoc/spriteobject/ServerAssetLoader;->smLoadingQueue:[Lcom/dchoc/spriteobject/ServerBundle;

    array-length v1, v1

    add-int/lit8 v1, v1, -0x1

    if-ge v0, v1, :cond_0

    sget-object v1, Lcom/dchoc/spriteobject/ServerAssetLoader;->smLoadingQueue:[Lcom/dchoc/spriteobject/ServerBundle;

    aget-object v1, v1, v0

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/ServerBundle;->getID()I

    move-result v1

    if-ne v1, p0, :cond_1

    sget v1, Lcom/dchoc/spriteobject/ServerAssetLoader;->smPrioIndex:I

    add-int/lit8 v1, v1, 0x1

    sput v1, Lcom/dchoc/spriteobject/ServerAssetLoader;->smPrioIndex:I

    sget-object v1, Lcom/dchoc/spriteobject/ServerAssetLoader;->smLoadingQueue:[Lcom/dchoc/spriteobject/ServerBundle;

    sget v2, Lcom/dchoc/spriteobject/ServerAssetLoader;->smPrioIndex:I

    aget-object v1, v1, v2

    sget-object v2, Lcom/dchoc/spriteobject/ServerAssetLoader;->smLoadingQueue:[Lcom/dchoc/spriteobject/ServerBundle;

    sget v3, Lcom/dchoc/spriteobject/ServerAssetLoader;->smPrioIndex:I

    sget-object v4, Lcom/dchoc/spriteobject/ServerAssetLoader;->smLoadingQueue:[Lcom/dchoc/spriteobject/ServerBundle;

    aget-object v4, v4, v0

    aput-object v4, v2, v3

    sget-object v2, Lcom/dchoc/spriteobject/ServerAssetLoader;->smLoadingQueue:[Lcom/dchoc/spriteobject/ServerBundle;

    aput-object v1, v2, v0

    :cond_0
    return-void

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method public static requestBundle(ILcom/dchoc/spriteobject/ServerAssetListener;)Z
    .locals 4

    const/4 v1, 0x0

    sget-boolean v0, Lcom/dchoc/spriteobject/ServerAssetLoader;->smEnabled:Z

    if-eqz v0, :cond_0

    sget-object v0, Lcom/dchoc/spriteobject/ServerAssetLoader;->smLoadingQueue:[Lcom/dchoc/spriteobject/ServerBundle;

    if-nez v0, :cond_1

    :cond_0
    :goto_0
    return v1

    :cond_1
    const/4 v2, 0x0

    move v0, v1

    :goto_1
    sget-object v3, Lcom/dchoc/spriteobject/ServerAssetLoader;->smLoadingQueue:[Lcom/dchoc/spriteobject/ServerBundle;

    array-length v3, v3

    if-ge v0, v3, :cond_3

    sget-object v3, Lcom/dchoc/spriteobject/ServerAssetLoader;->smLoadingQueue:[Lcom/dchoc/spriteobject/ServerBundle;

    aget-object v3, v3, v0

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/ServerBundle;->getID()I

    move-result v3

    if-ne v3, p0, :cond_2

    sget-object v2, Lcom/dchoc/spriteobject/ServerAssetLoader;->smLoadingQueue:[Lcom/dchoc/spriteobject/ServerBundle;

    aget-object v0, v2, v0

    :goto_2
    if-eqz v0, :cond_0

    if-eqz p1, :cond_0

    invoke-virtual {v0, p1}, Lcom/dchoc/spriteobject/ServerBundle;->addListener(Lcom/dchoc/spriteobject/ServerAssetListener;)V

    goto :goto_0

    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_3
    move-object v0, v2

    goto :goto_2
.end method

.method public static resumeLoading()V
    .locals 1

    sget-boolean v0, Lcom/dchoc/spriteobject/ServerAssetLoader;->smEnabled:Z

    if-eqz v0, :cond_0

    sget-object v0, Lcom/dchoc/spriteobject/ServerAssetLoader;->smInstance:Lcom/dchoc/spriteobject/ServerAssetLoader;

    iget-boolean v0, v0, Lcom/dchoc/spriteobject/ServerAssetLoader;->mLoadingStopped:Z

    if-eqz v0, :cond_0

    sget-object v0, Lcom/dchoc/spriteobject/ServerAssetLoader;->smInstance:Lcom/dchoc/spriteobject/ServerAssetLoader;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/ServerAssetLoader;->loadNextBundle()V

    :cond_0
    return-void
.end method


# virtual methods
.method public assetBundleLoaded(IZ)V
    .locals 1

    if-nez p2, :cond_0

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/dchoc/spriteobject/ServerAssetLoader;->mSomeFailed:Z

    :cond_0
    invoke-virtual {p0}, Lcom/dchoc/spriteobject/ServerAssetLoader;->loadNextBundle()V

    return-void
.end method

.method public loadNextBundle()V
    .locals 4

    const/4 v1, 0x0

    sget-object v0, Lcom/dchoc/spriteobject/ServerAssetLoader;->smLoadingQueue:[Lcom/dchoc/spriteobject/ServerBundle;

    if-nez v0, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    iput-boolean v1, p0, Lcom/dchoc/spriteobject/ServerAssetLoader;->mLoadingStopped:Z

    move v0, v1

    :cond_2
    :goto_1
    if-nez v0, :cond_0

    sget v2, Lcom/dchoc/spriteobject/ServerAssetLoader;->smLoadingIndex:I

    sget-object v3, Lcom/dchoc/spriteobject/ServerAssetLoader;->smLoadingQueue:[Lcom/dchoc/spriteobject/ServerBundle;

    array-length v3, v3

    if-ge v2, v3, :cond_0

    sget-object v2, Lcom/dchoc/spriteobject/ServerAssetLoader;->smLoadingQueue:[Lcom/dchoc/spriteobject/ServerBundle;

    sget v3, Lcom/dchoc/spriteobject/ServerAssetLoader;->smLoadingIndex:I

    aget-object v2, v2, v3

    if-eqz v2, :cond_3

    sget-object v0, Lcom/dchoc/spriteobject/ServerAssetLoader;->smLoadingQueue:[Lcom/dchoc/spriteobject/ServerBundle;

    sget v2, Lcom/dchoc/spriteobject/ServerAssetLoader;->smLoadingIndex:I

    aget-object v0, v0, v2

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/ServerBundle;->loadBundle()Z

    move-result v0

    :cond_3
    sget v2, Lcom/dchoc/spriteobject/ServerAssetLoader;->smLoadingIndex:I

    add-int/lit8 v2, v2, 0x1

    sput v2, Lcom/dchoc/spriteobject/ServerAssetLoader;->smLoadingIndex:I

    sget v2, Lcom/dchoc/spriteobject/ServerAssetLoader;->smPrioIndex:I

    sget v3, Lcom/dchoc/spriteobject/ServerAssetLoader;->smLoadingIndex:I

    if-ge v2, v3, :cond_4

    sget v2, Lcom/dchoc/spriteobject/ServerAssetLoader;->smLoadingIndex:I

    sput v2, Lcom/dchoc/spriteobject/ServerAssetLoader;->smPrioIndex:I

    :cond_4
    sget v2, Lcom/dchoc/spriteobject/ServerAssetLoader;->smLoadingIndex:I

    sget-object v3, Lcom/dchoc/spriteobject/ServerAssetLoader;->smLoadingQueue:[Lcom/dchoc/spriteobject/ServerBundle;

    array-length v3, v3

    if-ne v2, v3, :cond_2

    iget-boolean v2, p0, Lcom/dchoc/spriteobject/ServerAssetLoader;->mSomeFailed:Z

    if-eqz v2, :cond_6

    iput-boolean v1, p0, Lcom/dchoc/spriteobject/ServerAssetLoader;->mSomeFailed:Z

    sput v1, Lcom/dchoc/spriteobject/ServerAssetLoader;->smLoadingIndex:I

    invoke-static {}, Lcom/dchoc/idead/GameEngine;->getInstance()Lcom/dchoc/idead/GameEngine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/GameEngine;->isConnected()Z

    move-result v0

    if-nez v0, :cond_5

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/dchoc/spriteobject/ServerAssetLoader;->mLoadingStopped:Z

    goto :goto_0

    :cond_5
    move v0, v1

    goto :goto_1

    :cond_6
    sget-object v2, Lcom/dchoc/spriteobject/ServerAssetLoader;->smLoadingQueue:[Lcom/dchoc/spriteobject/ServerBundle;

    if-eqz v2, :cond_2

    const/4 v0, 0x0

    sput-object v0, Lcom/dchoc/spriteobject/ServerAssetLoader;->smLoadingQueue:[Lcom/dchoc/spriteobject/ServerBundle;

    goto :goto_0
.end method
