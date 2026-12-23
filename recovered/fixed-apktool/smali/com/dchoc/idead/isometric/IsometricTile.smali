.class public Lcom/dchoc/idead/isometric/IsometricTile;
.super Lcom/dchoc/idead/pathfinding/PathNode;


# static fields
.field public static final INITIAL_OBJECTS_CAPACITY:I = 0x3


# instance fields
.field private mCrop:Lcom/dchoc/idead/objects/FarmingObject;

.field private mDeferring:[Lcom/dchoc/idead/isometric/IsometricObject;

.field private mFence:Lcom/dchoc/idead/objects/FenceObject;

.field private mObjects:Ljava/util/Vector;

.field private mPlayer:Z

.field private mZombie:Z


# direct methods
.method public constructor <init>(BB)V
    .locals 3

    const/4 v2, 0x3

    const/4 v1, 0x0

    const/4 v0, 0x0

    invoke-direct {p0, p1, p2}, Lcom/dchoc/idead/pathfinding/PathNode;-><init>(BB)V

    iput-object v0, p0, Lcom/dchoc/idead/isometric/IsometricTile;->mFence:Lcom/dchoc/idead/objects/FenceObject;

    iput-object v0, p0, Lcom/dchoc/idead/isometric/IsometricTile;->mCrop:Lcom/dchoc/idead/objects/FarmingObject;

    iput-object v0, p0, Lcom/dchoc/idead/isometric/IsometricTile;->mDeferring:[Lcom/dchoc/idead/isometric/IsometricObject;

    iput-boolean v1, p0, Lcom/dchoc/idead/isometric/IsometricTile;->mZombie:Z

    iput-boolean v1, p0, Lcom/dchoc/idead/isometric/IsometricTile;->mPlayer:Z

    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0, v2}, Ljava/util/Vector;-><init>(I)V

    iput-object v0, p0, Lcom/dchoc/idead/isometric/IsometricTile;->mObjects:Ljava/util/Vector;

    new-array v0, v2, [Lcom/dchoc/idead/isometric/IsometricObject;

    iput-object v0, p0, Lcom/dchoc/idead/isometric/IsometricTile;->mDeferring:[Lcom/dchoc/idead/isometric/IsometricObject;

    return-void
.end method

.method public static getTileScale()F
    .locals 1

    invoke-static {}, Lcom/dchoc/iphonewrappers/DeviceWrapper;->useHDIngameGraphics()Z

    move-result v0

    if-eqz v0, :cond_0

    const v0, 0x3fa66666    # 1.3f

    :goto_0
    return v0

    :cond_0
    const v0, 0x3f266666    # 0.65f

    goto :goto_0
.end method

.method public static getTileSize()F
    .locals 1

    invoke-static {}, Lcom/dchoc/iphonewrappers/DeviceWrapper;->useHDIngameGraphics()Z

    move-result v0

    if-eqz v0, :cond_0

    const/high16 v0, 0x42c00000    # 96.0f

    :goto_0
    return v0

    :cond_0
    const/high16 v0, 0x42400000    # 48.0f

    goto :goto_0
.end method

.method public static getTilesSizeHalf()F
    .locals 1

    invoke-static {}, Lcom/dchoc/iphonewrappers/DeviceWrapper;->useHDIngameGraphics()Z

    move-result v0

    if-eqz v0, :cond_0

    const/high16 v0, 0x42400000    # 48.0f

    :goto_0
    return v0

    :cond_0
    const/high16 v0, 0x41c00000    # 24.0f

    goto :goto_0
.end method

.method private updateStatus(Lcom/dchoc/idead/isometric/IsometricObject;)V
    .locals 2

    const/4 v1, 0x1

    if-nez p1, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    invoke-virtual {p1}, Lcom/dchoc/idead/isometric/IsometricObject;->isWalkable()Z

    move-result v0

    if-nez v0, :cond_2

    iput-boolean v1, p0, Lcom/dchoc/idead/isometric/IsometricTile;->mOccupied:Z

    :cond_2
    invoke-virtual {p1}, Lcom/dchoc/idead/isometric/IsometricObject;->getType()I

    move-result v0

    packed-switch v0, :pswitch_data_0

    :pswitch_0
    goto :goto_0

    :pswitch_1
    iput-boolean v1, p0, Lcom/dchoc/idead/isometric/IsometricTile;->mPlayer:Z

    goto :goto_0

    :pswitch_2
    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricTile;->mFence:Lcom/dchoc/idead/objects/FenceObject;

    if-nez v0, :cond_0

    check-cast p1, Lcom/dchoc/idead/objects/FenceObject;

    iput-object p1, p0, Lcom/dchoc/idead/isometric/IsometricTile;->mFence:Lcom/dchoc/idead/objects/FenceObject;

    goto :goto_0

    :pswitch_3
    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricTile;->mCrop:Lcom/dchoc/idead/objects/FarmingObject;

    if-nez v0, :cond_0

    check-cast p1, Lcom/dchoc/idead/objects/FarmingObject;

    iput-object p1, p0, Lcom/dchoc/idead/isometric/IsometricTile;->mCrop:Lcom/dchoc/idead/objects/FarmingObject;

    goto :goto_0

    :pswitch_4
    iput-boolean v1, p0, Lcom/dchoc/idead/isometric/IsometricTile;->mZombie:Z

    goto :goto_0

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_4
        :pswitch_0
        :pswitch_0
        :pswitch_2
        :pswitch_3
        :pswitch_1
    .end packed-switch
.end method


# virtual methods
.method public addObject(Lcom/dchoc/idead/isometric/IsometricObject;)V
    .locals 1

    if-nez p1, :cond_0

    :goto_0
    return-void

    :cond_0
    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricTile;->mObjects:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    invoke-direct {p0, p1}, Lcom/dchoc/idead/isometric/IsometricTile;->updateStatus(Lcom/dchoc/idead/isometric/IsometricObject;)V

    goto :goto_0
.end method

.method public containsObject(Lcom/dchoc/idead/isometric/IsometricObject;)Z
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricTile;->mObjects:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->contains(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public getCrop()Lcom/dchoc/idead/objects/FarmingObject;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricTile;->mCrop:Lcom/dchoc/idead/objects/FarmingObject;

    return-object v0
.end method

.method public getDeferring(I)Lcom/dchoc/idead/isometric/IsometricObject;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricTile;->mDeferring:[Lcom/dchoc/idead/isometric/IsometricObject;

    aget-object v0, v0, p1

    return-object v0
.end method

.method public getFence()Lcom/dchoc/idead/objects/FenceObject;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricTile;->mFence:Lcom/dchoc/idead/objects/FenceObject;

    return-object v0
.end method

.method public getObjects()Ljava/util/Vector;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricTile;->mObjects:Ljava/util/Vector;

    return-object v0
.end method

.method public getX()F
    .locals 2

    iget-byte v0, p0, Lcom/dchoc/idead/isometric/IsometricTile;->mColumn:B

    int-to-float v0, v0

    invoke-static {}, Lcom/dchoc/idead/isometric/IsometricTile;->getTileSize()F

    move-result v1

    mul-float/2addr v0, v1

    invoke-static {}, Lcom/dchoc/idead/isometric/IsometricTile;->getTilesSizeHalf()F

    move-result v1

    add-float/2addr v0, v1

    return v0
.end method

.method public getY()F
    .locals 2

    iget-byte v0, p0, Lcom/dchoc/idead/isometric/IsometricTile;->mRow:B

    int-to-float v0, v0

    invoke-static {}, Lcom/dchoc/idead/isometric/IsometricTile;->getTileSize()F

    move-result v1

    mul-float/2addr v0, v1

    invoke-static {}, Lcom/dchoc/idead/isometric/IsometricTile;->getTilesSizeHalf()F

    move-result v1

    add-float/2addr v0, v1

    return v0
.end method

.method public hasCrop()Z
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricTile;->mCrop:Lcom/dchoc/idead/objects/FarmingObject;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public hasFence()Z
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricTile;->mFence:Lcom/dchoc/idead/objects/FenceObject;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public hasObjects()Z
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricTile;->mObjects:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public hasPlayer()Z
    .locals 1

    iget-boolean v0, p0, Lcom/dchoc/idead/isometric/IsometricTile;->mPlayer:Z

    return v0
.end method

.method public hasZombie()Z
    .locals 1

    iget-boolean v0, p0, Lcom/dchoc/idead/isometric/IsometricTile;->mZombie:Z

    return v0
.end method

.method public isValid(Lcom/dchoc/idead/isometric/IsometricObject;)Z
    .locals 4

    const/4 v3, 0x1

    const/4 v2, 0x0

    iget-boolean v0, p0, Lcom/dchoc/idead/isometric/IsometricTile;->mOccupied:Z

    if-eqz v0, :cond_1

    if-nez p1, :cond_1

    move v2, v3

    :cond_0
    :goto_0
    return v2

    :cond_1
    move v1, v2

    :goto_1
    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricTile;->mObjects:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricTile;->mObjects:Ljava/util/Vector;

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/isometric/IsometricObject;

    if-eq v0, p1, :cond_2

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricObject;->isWalkable()Z

    move-result v0

    if-nez v0, :cond_2

    move v2, v3

    goto :goto_0

    :cond_2
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_1
.end method

.method public removeAllObjects()V
    .locals 2

    const/4 v1, 0x0

    const/4 v0, 0x0

    iput-object v1, p0, Lcom/dchoc/idead/isometric/IsometricTile;->mFence:Lcom/dchoc/idead/objects/FenceObject;

    iput-object v1, p0, Lcom/dchoc/idead/isometric/IsometricTile;->mCrop:Lcom/dchoc/idead/objects/FarmingObject;

    iput-boolean v0, p0, Lcom/dchoc/idead/isometric/IsometricTile;->mOccupied:Z

    iput-boolean v0, p0, Lcom/dchoc/idead/isometric/IsometricTile;->mZombie:Z

    iput-boolean v0, p0, Lcom/dchoc/idead/isometric/IsometricTile;->mPlayer:Z

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricTile;->mObjects:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->removeAllElements()V

    invoke-virtual {p0}, Lcom/dchoc/idead/isometric/IsometricTile;->resetDeferring()V

    return-void
.end method

.method public removeObject(Lcom/dchoc/idead/isometric/IsometricObject;)V
    .locals 1

    if-nez p1, :cond_0

    :goto_0
    return-void

    :cond_0
    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricTile;->mObjects:Ljava/util/Vector;

    invoke-static {p1, v0}, Lcom/dchoc/toolkit/ToolkitHelpers;->fastRemove(Ljava/lang/Object;Ljava/util/Vector;)V

    invoke-virtual {p0}, Lcom/dchoc/idead/isometric/IsometricTile;->updateObjects()V

    goto :goto_0
.end method

.method public resetDeferring()V
    .locals 3

    const/4 v2, 0x0

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricTile;->mDeferring:[Lcom/dchoc/idead/isometric/IsometricObject;

    const/4 v1, 0x0

    aput-object v2, v0, v1

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricTile;->mDeferring:[Lcom/dchoc/idead/isometric/IsometricObject;

    const/4 v1, 0x1

    aput-object v2, v0, v1

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricTile;->mDeferring:[Lcom/dchoc/idead/isometric/IsometricObject;

    const/4 v1, 0x2

    aput-object v2, v0, v1

    return-void
.end method

.method public setDeferring(Lcom/dchoc/idead/isometric/IsometricObject;)V
    .locals 2

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricTile;->mDeferring:[Lcom/dchoc/idead/isometric/IsometricObject;

    invoke-virtual {p1}, Lcom/dchoc/idead/isometric/IsometricObject;->getLayer()I

    move-result v1

    aput-object p1, v0, v1

    return-void
.end method

.method public updateObjects()V
    .locals 2

    const/4 v1, 0x0

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/dchoc/idead/isometric/IsometricTile;->mOccupied:Z

    iput-boolean v0, p0, Lcom/dchoc/idead/isometric/IsometricTile;->mZombie:Z

    iput-boolean v0, p0, Lcom/dchoc/idead/isometric/IsometricTile;->mPlayer:Z

    iput-object v1, p0, Lcom/dchoc/idead/isometric/IsometricTile;->mFence:Lcom/dchoc/idead/objects/FenceObject;

    iput-object v1, p0, Lcom/dchoc/idead/isometric/IsometricTile;->mCrop:Lcom/dchoc/idead/objects/FarmingObject;

    move v1, v0

    :goto_0
    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricTile;->mObjects:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricTile;->mObjects:Ljava/util/Vector;

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/isometric/IsometricObject;

    invoke-direct {p0, v0}, Lcom/dchoc/idead/isometric/IsometricTile;->updateStatus(Lcom/dchoc/idead/isometric/IsometricObject;)V

    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0

    :cond_0
    return-void
.end method
