.class public Lcom/dchoc/idead/objects/DecorationObject;
.super Lcom/dchoc/idead/objects/StaticObject;


# static fields
.field public static final ANIMATION_HORIZONTAL:I = 0x1

.field public static final ANIMATION_VERTICAL:I = 0x0

.field public static final ROTATION_HORIZONTAL:I = 0x1

.field public static final ROTATION_VERTICAL:I

.field public static final STATE_IDLE:I


# instance fields
.field protected mRotation:I

.field protected mShowAfterMission:Lcom/dchoc/idead/missions/Mission;

.field protected mState:I


# direct methods
.method public constructor <init>(Lcom/dchoc/idead/isometric/IsometricScene;)V
    .locals 1

    const/4 v0, 0x4

    invoke-direct {p0, p1, v0}, Lcom/dchoc/idead/objects/StaticObject;-><init>(Lcom/dchoc/idead/isometric/IsometricScene;I)V

    return-void
.end method


# virtual methods
.method public changeState(I)V
    .locals 3

    const/4 v2, 0x1

    packed-switch p1, :pswitch_data_0

    :goto_0
    iput p1, p0, Lcom/dchoc/idead/objects/DecorationObject;->mState:I

    return-void

    :pswitch_0
    iget v0, p0, Lcom/dchoc/idead/objects/DecorationObject;->mRotation:I

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/objects/DecorationObject;->mAnimations:Lcom/dchoc/idead/animation/Animations;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/idead/animation/Animations;->changeAnimation(IZ)V

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/dchoc/idead/objects/DecorationObject;->mAnimations:Lcom/dchoc/idead/animation/Animations;

    invoke-virtual {v0, v2, v2}, Lcom/dchoc/idead/animation/Animations;->changeAnimation(IZ)V

    goto :goto_0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public doDraw(Lcom/dchoc/idead/isometric/Camera;)V
    .locals 1

    invoke-virtual {p0}, Lcom/dchoc/idead/objects/DecorationObject;->isHiddenByMission()Z

    move-result v0

    if-eqz v0, :cond_0

    :goto_0
    return-void

    :cond_0
    invoke-super {p0, p1}, Lcom/dchoc/idead/objects/StaticObject;->doDraw(Lcom/dchoc/idead/isometric/Camera;)V

    goto :goto_0
.end method

.method public getCollision()Lcom/dchoc/spriteobject/SpriteObject;
    .locals 3

    iget-object v0, p0, Lcom/dchoc/idead/objects/DecorationObject;->mItem:Lcom/dchoc/idead/items/Item;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/Item;->getCollisions()[Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    if-eqz v0, :cond_0

    array-length v1, v0

    iget v2, p0, Lcom/dchoc/idead/objects/DecorationObject;->mRotation:I

    if-le v1, v2, :cond_0

    iget v1, p0, Lcom/dchoc/idead/objects/DecorationObject;->mRotation:I

    aget-object v0, v0, v1

    :goto_0
    return-object v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public getRotation()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/objects/DecorationObject;->mRotation:I

    return v0
.end method

.method public getState()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/objects/DecorationObject;->mState:I

    return v0
.end method

.method public getTileSizeX()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/objects/DecorationObject;->mRotation:I

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/objects/DecorationObject;->mItem:Lcom/dchoc/idead/items/Item;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/Item;->getTileSizeX()I

    move-result v0

    :goto_0
    return v0

    :cond_0
    iget-object v0, p0, Lcom/dchoc/idead/objects/DecorationObject;->mItem:Lcom/dchoc/idead/items/Item;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/Item;->getTileSizeY()I

    move-result v0

    goto :goto_0
.end method

.method public getTileSizeY()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/objects/DecorationObject;->mRotation:I

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/objects/DecorationObject;->mItem:Lcom/dchoc/idead/items/Item;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/Item;->getTileSizeY()I

    move-result v0

    :goto_0
    return v0

    :cond_0
    iget-object v0, p0, Lcom/dchoc/idead/objects/DecorationObject;->mItem:Lcom/dchoc/idead/items/Item;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/Item;->getTileSizeX()I

    move-result v0

    goto :goto_0
.end method

.method public init(FFLcom/dchoc/idead/items/DecorationItem;)V
    .locals 2

    const/4 v1, 0x0

    invoke-super {p0, p1, p2, p3}, Lcom/dchoc/idead/objects/StaticObject;->init(FFLcom/dchoc/idead/items/Item;)V

    invoke-virtual {p3}, Lcom/dchoc/idead/items/DecorationItem;->getShowAfterMission()I

    move-result v0

    invoke-static {v0}, Lcom/dchoc/idead/missions/MissionManager;->getMission(I)Lcom/dchoc/idead/missions/Mission;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/idead/objects/DecorationObject;->mShowAfterMission:Lcom/dchoc/idead/missions/Mission;

    iput v1, p0, Lcom/dchoc/idead/objects/DecorationObject;->mRotation:I

    invoke-virtual {p0, v1}, Lcom/dchoc/idead/objects/DecorationObject;->changeState(I)V

    return-void
.end method

.method public isFloor()Z
    .locals 2

    const/4 v0, 0x1

    iget-object v1, p0, Lcom/dchoc/idead/objects/DecorationObject;->mItem:Lcom/dchoc/idead/items/Item;

    invoke-virtual {v1}, Lcom/dchoc/idead/items/Item;->getLayer()I

    move-result v1

    if-ne v1, v0, :cond_0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isHiddenByMission()Z
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/objects/DecorationObject;->mShowAfterMission:Lcom/dchoc/idead/missions/Mission;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/objects/DecorationObject;->mShowAfterMission:Lcom/dchoc/idead/missions/Mission;

    invoke-virtual {v0}, Lcom/dchoc/idead/missions/Mission;->isCompleted()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isHiddenable()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public isPoolable()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public isRotateable()Z
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/objects/DecorationObject;->mItem:Lcom/dchoc/idead/items/Item;

    check-cast v0, Lcom/dchoc/idead/items/DecorationItem;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/DecorationItem;->isRotatable()Z

    move-result v0

    return v0
.end method

.method public setRotation(I)V
    .locals 9

    const/4 v8, 0x1

    const/4 v3, 0x0

    iget v0, p0, Lcom/dchoc/idead/objects/DecorationObject;->mRotation:I

    if-eq v0, p1, :cond_0

    invoke-virtual {p0}, Lcom/dchoc/idead/objects/DecorationObject;->isRotateable()Z

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    iput p1, p0, Lcom/dchoc/idead/objects/DecorationObject;->mRotation:I

    iget v0, p0, Lcom/dchoc/idead/objects/DecorationObject;->mRotation:I

    if-nez v0, :cond_3

    iget-object v0, p0, Lcom/dchoc/idead/objects/DecorationObject;->mItem:Lcom/dchoc/idead/items/Item;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/Item;->getTileSizeX()I

    move-result v0

    :goto_1
    iget v1, p0, Lcom/dchoc/idead/objects/DecorationObject;->mRotation:I

    if-nez v1, :cond_4

    iget-object v1, p0, Lcom/dchoc/idead/objects/DecorationObject;->mItem:Lcom/dchoc/idead/items/Item;

    invoke-virtual {v1}, Lcom/dchoc/idead/items/Item;->getTileSizeY()I

    move-result v1

    :goto_2
    move v4, v3

    :goto_3
    if-ge v4, v1, :cond_6

    move v2, v3

    :goto_4
    if-ge v2, v0, :cond_5

    iget-object v5, p0, Lcom/dchoc/idead/objects/DecorationObject;->mScene:Lcom/dchoc/idead/isometric/IsometricScene;

    iget-object v6, p0, Lcom/dchoc/idead/objects/DecorationObject;->mTile:Lcom/dchoc/idead/isometric/IsometricTile;

    invoke-virtual {v6}, Lcom/dchoc/idead/isometric/IsometricTile;->getColumn()I

    move-result v6

    add-int/2addr v6, v4

    iget-object v7, p0, Lcom/dchoc/idead/objects/DecorationObject;->mTile:Lcom/dchoc/idead/isometric/IsometricTile;

    invoke-virtual {v7}, Lcom/dchoc/idead/isometric/IsometricTile;->getRow()I

    move-result v7

    sub-int/2addr v7, v2

    invoke-virtual {v5, v6, v7}, Lcom/dchoc/idead/isometric/IsometricScene;->getTile(II)Lcom/dchoc/idead/isometric/IsometricTile;

    move-result-object v5

    if-eqz v5, :cond_2

    invoke-virtual {v5, p0}, Lcom/dchoc/idead/isometric/IsometricTile;->removeObject(Lcom/dchoc/idead/isometric/IsometricObject;)V

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    :cond_3
    iget-object v0, p0, Lcom/dchoc/idead/objects/DecorationObject;->mItem:Lcom/dchoc/idead/items/Item;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/Item;->getTileSizeY()I

    move-result v0

    goto :goto_1

    :cond_4
    iget-object v1, p0, Lcom/dchoc/idead/objects/DecorationObject;->mItem:Lcom/dchoc/idead/items/Item;

    invoke-virtual {v1}, Lcom/dchoc/idead/items/Item;->getTileSizeX()I

    move-result v1

    goto :goto_2

    :cond_5
    add-int/lit8 v2, v4, 0x1

    move v4, v2

    goto :goto_3

    :cond_6
    move v4, v3

    :goto_5
    if-ge v4, v0, :cond_9

    move v2, v3

    :goto_6
    if-ge v2, v1, :cond_8

    iget-object v5, p0, Lcom/dchoc/idead/objects/DecorationObject;->mScene:Lcom/dchoc/idead/isometric/IsometricScene;

    iget-object v6, p0, Lcom/dchoc/idead/objects/DecorationObject;->mTile:Lcom/dchoc/idead/isometric/IsometricTile;

    invoke-virtual {v6}, Lcom/dchoc/idead/isometric/IsometricTile;->getColumn()I

    move-result v6

    add-int/2addr v6, v4

    iget-object v7, p0, Lcom/dchoc/idead/objects/DecorationObject;->mTile:Lcom/dchoc/idead/isometric/IsometricTile;

    invoke-virtual {v7}, Lcom/dchoc/idead/isometric/IsometricTile;->getRow()I

    move-result v7

    sub-int/2addr v7, v2

    invoke-virtual {v5, v6, v7}, Lcom/dchoc/idead/isometric/IsometricScene;->getTile(II)Lcom/dchoc/idead/isometric/IsometricTile;

    move-result-object v5

    if-eqz v5, :cond_7

    invoke-virtual {v5, p0}, Lcom/dchoc/idead/isometric/IsometricTile;->addObject(Lcom/dchoc/idead/isometric/IsometricObject;)V

    :cond_7
    add-int/lit8 v2, v2, 0x1

    goto :goto_6

    :cond_8
    add-int/lit8 v2, v4, 0x1

    move v4, v2

    goto :goto_5

    :cond_9
    if-gt v0, v8, :cond_a

    if-le v1, v8, :cond_b

    :cond_a
    iget-object v0, p0, Lcom/dchoc/idead/objects/DecorationObject;->mScene:Lcom/dchoc/idead/isometric/IsometricScene;

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricScene;->setUpdateDeferredTiles()V

    :cond_b
    iget v0, p0, Lcom/dchoc/idead/objects/DecorationObject;->mState:I

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/objects/DecorationObject;->changeState(I)V

    goto :goto_0
.end method
