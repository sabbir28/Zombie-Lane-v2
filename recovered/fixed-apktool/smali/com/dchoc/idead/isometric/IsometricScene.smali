.class public Lcom/dchoc/idead/isometric/IsometricScene;
.super Ljava/lang/Object;


# static fields
.field public static final ACCESSIBLE_TILES_MAX_COUNT:I = 0xfa

.field public static FORCE_GESTURE_EVENT:Z = false

.field public static final INITIAL_ALERTED_OBJECTS_CAPACITY:I = 0x18

.field public static final INITIAL_ALERTED_ZOMBIES_CAPACITY:I = 0x8

.field public static final INITIAL_FEEDBACKS_CAPACITY:I = 0x8

.field public static final INITIAL_FENCES_CAPACITY:I = 0x80

.field public static final INITIAL_FLOATERS_CAPACITY:I = 0x8

.field public static final INITIAL_NEIGHBORS_CAPACITY:I = 0x10

.field public static final INITIAL_OBJECTS_CAPACITY:I = 0x30

.field public static final INITIAL_OBJECTS_POOL_CAPACITY:I = 0x200

.field public static final STATE_MOVE_SELECTED_OBJECT:I = 0x2

.field public static final STATE_NONE:I = 0x0

.field public static final STATE_SELECT_OBJECT:I = 0x1

.field private static fenceIndex:I

.field private static itemBlueCard:Lcom/dchoc/idead/items/CollectibleItem;

.field private static itemDropper:Lcom/dchoc/idead/items/CollectibleItem;

.field private static itemGreenCard:Lcom/dchoc/idead/items/CollectibleItem;

.field private static itemPaper:Lcom/dchoc/idead/items/DestructibleItem;

.field private static itemPetriDish:Lcom/dchoc/idead/items/CollectibleItem;

.field private static itemRedCard:Lcom/dchoc/idead/items/CollectibleItem;

.field private static itemTestTube:Lcom/dchoc/idead/items/CollectibleItem;

.field private static lootIndex:I

.field private static mRecreateZombies:Z

.field public static mRecreateZombiesTest:Z

.field public static smGreenGlow:Lcom/dchoc/spriteobject/SpriteObject;

.field public static smRedGlow:Lcom/dchoc/spriteobject/SpriteObject;

.field private static zombieIndex:I

.field private static zombieItemBossHillBilly:Lcom/dchoc/idead/items/ZombieItem;

.field private static zombieItemBossVendor:Lcom/dchoc/idead/items/ZombieItem;

.field private static zombieItemBossWeak:Lcom/dchoc/idead/items/ZombieItem;

.field private static zombieItemConstruction:Lcom/dchoc/idead/items/ZombieItem;

.field private static zombieItemFarmer:Lcom/dchoc/idead/items/ZombieItem;

.field private static zombieItemFirefighter:Lcom/dchoc/idead/items/ZombieItem;

.field private static zombieItemGas:Lcom/dchoc/idead/items/ZombieItem;

.field private static zombieItemJanitor:Lcom/dchoc/idead/items/ZombieItem;

.field private static zombieItemMilitary:Lcom/dchoc/idead/items/ZombieItem;

.field private static zombieItemPineMart:Lcom/dchoc/idead/items/ZombieItem;

.field private static zombieItemPlumber:Lcom/dchoc/idead/items/ZombieItem;

.field private static zombieItemSalesman:Lcom/dchoc/idead/items/ZombieItem;

.field private static zombieItemWaitress:Lcom/dchoc/idead/items/ZombieItem;


# instance fields
.field private mAlertedObjects:Ljava/util/Vector;

.field private mAlertedZombies:Ljava/util/Vector;

.field private mCamera:Lcom/dchoc/idead/isometric/Camera;

.field private mCharacter:Lcom/dchoc/idead/characters/NeighborCharacter;

.field private mColumns:I

.field private mDeferredObjects:Ljava/util/Vector;

.field private mDrawID:S

.field private mFeedbacks:Ljava/util/Vector;

.field private mFloaters:Ljava/util/Vector;

.field private mFloor:Lcom/dchoc/idead/isometric/IsometricFloor;

.field private mGameEngine:Lcom/dchoc/idead/GameEngine;

.field private mGestureX:I

.field private mGestureY:I

.field private mGradientBackground:Lcom/dchoc/spriteobject/SpriteObject;

.field private mHeight:F

.field private mHiddenID:S

.field private mHighlightObject:Lcom/dchoc/idead/isometric/IsometricObject;

.field private mLootRewards:Lcom/dchoc/idead/objects/LootRewardManager;

.field private mNeighborDesAvatarDescription:Lcom/dchoc/idead/player/AvatarDescription;

.field private mObjects:[Ljava/util/Vector;

.field private mObjectsPool:Ljava/util/Vector;

.field private mObjectsQuery:Ljava/util/Vector;

.field private mObjectsTree:Lcom/dchoc/collection/Quadtree;

.field private mOutsideViewpointTimer:I

.field private mPathfinder:Lcom/dchoc/idead/pathfinding/Pathfinder;

.field private mPlayer:Lcom/dchoc/idead/characters/PlayerCharacter;

.field private mRows:I

.field private mScale:F

.field private mSelectedObject:Lcom/dchoc/idead/isometric/IsometricObject;

.field private mSelectedObjectAtValidPosition:Z

.field private mSelectedObjectDelta:Lcom/dchoc/math/Vec2;

.field private mSelectedObjectPressed:Z

.field private mSelectedObjectTile:Lcom/dchoc/idead/isometric/IsometricTile;

.field private mState:I

.field private mTiles:[[Lcom/dchoc/idead/isometric/IsometricTile;

.field private mTouchIdleTimer:I

.field private mUpdateAlertedObjects:Z

.field private mUpdateBreakbleObjects:J

.field private mUpdateDeferredTiles:Z

.field private mUpdateFences:Z

.field private mUpdateHiddenObjects:Z

.field private mUpdateNeighbors:Z

.field private mVisibleID:S

.field private mWidth:F


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const/4 v1, 0x1

    const/4 v0, 0x0

    sput-boolean v1, Lcom/dchoc/idead/isometric/IsometricScene;->mRecreateZombies:Z

    sput-boolean v1, Lcom/dchoc/idead/isometric/IsometricScene;->mRecreateZombiesTest:Z

    sput v0, Lcom/dchoc/idead/isometric/IsometricScene;->lootIndex:I

    sput v0, Lcom/dchoc/idead/isometric/IsometricScene;->zombieIndex:I

    sput v0, Lcom/dchoc/idead/isometric/IsometricScene;->fenceIndex:I

    sput-boolean v0, Lcom/dchoc/idead/isometric/IsometricScene;->FORCE_GESTURE_EVENT:Z

    return-void
.end method

.method public constructor <init>(Lcom/dchoc/idead/GameEngine;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mGameEngine:Lcom/dchoc/idead/GameEngine;

    return-void
.end method

.method private createObject(I)Lcom/dchoc/idead/isometric/IsometricObject;
    .locals 3

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mObjectsPool:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_1

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mObjectsPool:Ljava/util/Vector;

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/isometric/IsometricObject;

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricObject;->getType()I

    move-result v2

    if-ne v2, p1, :cond_0

    iget-object v2, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mObjectsPool:Ljava/util/Vector;

    invoke-static {v1, v2}, Lcom/dchoc/toolkit/ToolkitHelpers;->fastRemove(ILjava/util/Vector;)V

    :goto_1
    return-object v0

    :cond_0
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0

    :cond_1
    packed-switch p1, :pswitch_data_0

    const/4 v0, 0x0

    goto :goto_1

    :pswitch_0
    new-instance v0, Lcom/dchoc/idead/objects/ConstructionObject;

    invoke-direct {v0, p0}, Lcom/dchoc/idead/objects/ConstructionObject;-><init>(Lcom/dchoc/idead/isometric/IsometricScene;)V

    goto :goto_1

    :pswitch_1
    new-instance v0, Lcom/dchoc/idead/objects/DecorationObject;

    invoke-direct {v0, p0}, Lcom/dchoc/idead/objects/DecorationObject;-><init>(Lcom/dchoc/idead/isometric/IsometricScene;)V

    goto :goto_1

    :pswitch_2
    new-instance v0, Lcom/dchoc/idead/objects/FarmingObject;

    invoke-direct {v0, p0}, Lcom/dchoc/idead/objects/FarmingObject;-><init>(Lcom/dchoc/idead/isometric/IsometricScene;)V

    goto :goto_1

    :pswitch_3
    new-instance v0, Lcom/dchoc/idead/objects/FenceObject;

    invoke-direct {v0, p0}, Lcom/dchoc/idead/objects/FenceObject;-><init>(Lcom/dchoc/idead/isometric/IsometricScene;)V

    goto :goto_1

    :pswitch_4
    new-instance v0, Lcom/dchoc/idead/objects/LootObject;

    invoke-direct {v0, p0}, Lcom/dchoc/idead/objects/LootObject;-><init>(Lcom/dchoc/idead/isometric/IsometricScene;)V

    goto :goto_1

    :pswitch_5
    new-instance v0, Lcom/dchoc/idead/characters/NeighborCharacter;

    invoke-direct {v0, p0}, Lcom/dchoc/idead/characters/NeighborCharacter;-><init>(Lcom/dchoc/idead/isometric/IsometricScene;)V

    goto :goto_1

    :pswitch_6
    new-instance v0, Lcom/dchoc/idead/characters/PlayerCharacter;

    invoke-direct {v0, p0}, Lcom/dchoc/idead/characters/PlayerCharacter;-><init>(Lcom/dchoc/idead/isometric/IsometricScene;)V

    goto :goto_1

    :pswitch_7
    new-instance v0, Lcom/dchoc/idead/characters/ZombieCharacter;

    invoke-direct {v0, p0}, Lcom/dchoc/idead/characters/ZombieCharacter;-><init>(Lcom/dchoc/idead/isometric/IsometricScene;)V

    goto :goto_1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_6
        :pswitch_7
        :pswitch_4
        :pswitch_1
        :pswitch_3
        :pswitch_2
        :pswitch_5
    .end packed-switch
.end method

.method private drawDebug()V
    .locals 10

    const/16 v9, 0xa

    const/16 v8, 0x8

    const/4 v1, 0x0

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mObjectsTree:Lcom/dchoc/collection/Quadtree;

    iget-object v2, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mCamera:Lcom/dchoc/idead/isometric/Camera;

    invoke-virtual {v2}, Lcom/dchoc/idead/isometric/Camera;->getX()F

    move-result v2

    neg-float v2, v2

    iget-object v3, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mCamera:Lcom/dchoc/idead/isometric/Camera;

    invoke-virtual {v3}, Lcom/dchoc/idead/isometric/Camera;->getY()F

    move-result v3

    neg-float v3, v3

    invoke-virtual {v0, v2, v3}, Lcom/dchoc/collection/Quadtree;->doDraw(FF)V

    move v0, v1

    :goto_0
    iget v2, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mColumns:I

    if-ge v0, v2, :cond_3

    move v2, v1

    :goto_1
    iget v3, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mRows:I

    if-ge v2, v3, :cond_2

    invoke-virtual {p0, v0, v2}, Lcom/dchoc/idead/isometric/IsometricScene;->getTile(II)Lcom/dchoc/idead/isometric/IsometricTile;

    move-result-object v3

    invoke-virtual {v3}, Lcom/dchoc/idead/isometric/IsometricTile;->getX()F

    move-result v4

    invoke-virtual {v3}, Lcom/dchoc/idead/isometric/IsometricTile;->getY()F

    move-result v5

    invoke-static {v4, v5}, Lcom/dchoc/idead/Transform;->toScreen(FF)Lcom/dchoc/math/Vec2;

    move-result-object v4

    invoke-virtual {v4}, Lcom/dchoc/math/Vec2;->getX()F

    move-result v5

    iget-object v6, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mCamera:Lcom/dchoc/idead/isometric/Camera;

    invoke-virtual {v6}, Lcom/dchoc/idead/isometric/Camera;->getX()F

    move-result v6

    sub-float/2addr v5, v6

    float-to-int v5, v5

    invoke-virtual {v4}, Lcom/dchoc/math/Vec2;->getY()F

    move-result v4

    iget-object v6, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mCamera:Lcom/dchoc/idead/isometric/Camera;

    invoke-virtual {v6}, Lcom/dchoc/idead/isometric/Camera;->getY()F

    move-result v6

    sub-float/2addr v4, v6

    float-to-int v4, v4

    invoke-virtual {v3}, Lcom/dchoc/idead/isometric/IsometricTile;->isOccupied()Z

    move-result v6

    if-eqz v6, :cond_0

    const/high16 v6, 0xff0000

    invoke-static {v6}, Lcom/dchoc/opengl/OGL;->setColorRGB(I)V

    add-int/lit8 v6, v5, -0x5

    add-int/lit8 v7, v4, -0x5

    invoke-static {v6, v7, v9, v9}, Lcom/dchoc/opengl/OGL;->drawRect(IIII)V

    :cond_0
    invoke-virtual {v3}, Lcom/dchoc/idead/isometric/IsometricTile;->isAccessible()Z

    move-result v3

    if-eqz v3, :cond_1

    const v3, 0xff00

    invoke-static {v3}, Lcom/dchoc/opengl/OGL;->setColorRGB(I)V

    add-int/lit8 v3, v5, -0x4

    add-int/lit8 v4, v4, -0x4

    invoke-static {v3, v4, v8, v8}, Lcom/dchoc/opengl/OGL;->drawRect(IIII)V

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_3
    return-void
.end method

.method private drawDeferredRecursive(Lcom/dchoc/idead/isometric/IsometricObject;)V
    .locals 4

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mDeferredObjects:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_1

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mDeferredObjects:Ljava/util/Vector;

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/isometric/IsometricObject;

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricObject;->getDrawId()S

    move-result v2

    iget-short v3, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mDrawID:S

    if-eq v2, v3, :cond_0

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricObject;->getTile()Lcom/dchoc/idead/isometric/IsometricTile;

    move-result-object v2

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricObject;->getLayer()I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/dchoc/idead/isometric/IsometricTile;->getDeferring(I)Lcom/dchoc/idead/isometric/IsometricObject;

    move-result-object v2

    invoke-virtual {v2}, Lcom/dchoc/idead/isometric/IsometricObject;->getDrawId()S

    move-result v2

    iget-short v3, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mDrawID:S

    if-ne v2, v3, :cond_0

    iget-object v2, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mCamera:Lcom/dchoc/idead/isometric/Camera;

    invoke-virtual {v0, v2}, Lcom/dchoc/idead/isometric/IsometricObject;->doDraw(Lcom/dchoc/idead/isometric/Camera;)V

    iget-short v2, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mDrawID:S

    invoke-virtual {v0, v2}, Lcom/dchoc/idead/isometric/IsometricObject;->setDrawId(S)V

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricObject;->isDeferring()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-direct {p0, v0}, Lcom/dchoc/idead/isometric/IsometricScene;->drawDeferredRecursive(Lcom/dchoc/idead/isometric/IsometricObject;)V

    :cond_0
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0

    :cond_1
    return-void
.end method

.method public static getFenceIndex()I
    .locals 2

    sget v0, Lcom/dchoc/idead/isometric/IsometricScene;->fenceIndex:I

    add-int/lit8 v1, v0, 0x1

    sput v1, Lcom/dchoc/idead/isometric/IsometricScene;->fenceIndex:I

    return v0
.end method

.method public static getLootIndex()I
    .locals 2

    sget v0, Lcom/dchoc/idead/isometric/IsometricScene;->lootIndex:I

    add-int/lit8 v1, v0, 0x1

    sput v1, Lcom/dchoc/idead/isometric/IsometricScene;->lootIndex:I

    return v0
.end method

.method private getRandomTile()Lcom/dchoc/idead/isometric/IsometricTile;
    .locals 5

    const/4 v1, 0x0

    move v0, v1

    :goto_0
    iget v2, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mColumns:I

    if-ge v0, v2, :cond_2

    move v2, v1

    :goto_1
    iget v3, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mRows:I

    if-ge v2, v3, :cond_1

    invoke-virtual {p0, v0, v0}, Lcom/dchoc/idead/isometric/IsometricScene;->getTile(II)Lcom/dchoc/idead/isometric/IsometricTile;

    move-result-object v3

    invoke-virtual {v3}, Lcom/dchoc/idead/isometric/IsometricTile;->isOccupied()Z

    move-result v4

    if-nez v4, :cond_0

    move-object v0, v3

    :goto_2
    return-object v0

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    goto :goto_2
.end method

.method public static getZombieIndex()I
    .locals 2

    sget v0, Lcom/dchoc/idead/isometric/IsometricScene;->zombieIndex:I

    add-int/lit8 v1, v0, 0x1

    sput v1, Lcom/dchoc/idead/isometric/IsometricScene;->zombieIndex:I

    return v0
.end method

.method public static isObjectFrontOf(Lcom/dchoc/idead/isometric/IsometricObject;Lcom/dchoc/idead/isometric/IsometricObject;)Z
    .locals 4

    const/4 v1, 0x1

    const/4 v0, 0x0

    invoke-virtual {p0}, Lcom/dchoc/idead/isometric/IsometricObject;->getLayer()I

    move-result v2

    invoke-virtual {p1}, Lcom/dchoc/idead/isometric/IsometricObject;->getLayer()I

    move-result v3

    if-le v2, v3, :cond_1

    move v0, v1

    :cond_0
    :goto_0
    return v0

    :cond_1
    invoke-virtual {p0}, Lcom/dchoc/idead/isometric/IsometricObject;->getLayer()I

    move-result v2

    invoke-virtual {p1}, Lcom/dchoc/idead/isometric/IsometricObject;->getLayer()I

    move-result v3

    if-lt v2, v3, :cond_0

    invoke-virtual {p0}, Lcom/dchoc/idead/isometric/IsometricObject;->getY()F

    move-result v2

    invoke-virtual {p1}, Lcom/dchoc/idead/isometric/IsometricObject;->getY()F

    move-result v3

    cmpl-float v2, v2, v3

    if-gtz v2, :cond_2

    invoke-virtual {p0}, Lcom/dchoc/idead/isometric/IsometricObject;->getY()F

    move-result v2

    invoke-virtual {p1}, Lcom/dchoc/idead/isometric/IsometricObject;->getY()F

    move-result v3

    cmpl-float v2, v2, v3

    if-nez v2, :cond_0

    invoke-virtual {p0}, Lcom/dchoc/idead/isometric/IsometricObject;->getX()F

    move-result v2

    invoke-virtual {p1}, Lcom/dchoc/idead/isometric/IsometricObject;->getX()F

    move-result v3

    cmpg-float v2, v2, v3

    if-gez v2, :cond_0

    :cond_2
    move v0, v1

    goto :goto_0
.end method

.method private poolObject(Lcom/dchoc/idead/isometric/IsometricObject;)V
    .locals 1

    if-nez p1, :cond_0

    :goto_0
    return-void

    :cond_0
    invoke-virtual {p1}, Lcom/dchoc/idead/isometric/IsometricObject;->isPoolable()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mObjectsPool:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    goto :goto_0

    :cond_1
    invoke-virtual {p1}, Lcom/dchoc/idead/isometric/IsometricObject;->getAnimations()Lcom/dchoc/idead/animation/Animations;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/animation/Animations;->remove()V

    goto :goto_0
.end method

.method private static quicksort(Ljava/util/Vector;II)V
    .locals 8

    const/4 v3, 0x1

    const/4 v2, 0x0

    if-lt p1, p2, :cond_0

    :goto_0
    return-void

    :cond_0
    add-int v0, p1, p2

    div-int/lit8 v0, v0, 0x2

    invoke-virtual {p0, p1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p0, v0}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {p0, v4, p1}, Ljava/util/Vector;->setElementAt(Ljava/lang/Object;I)V

    invoke-virtual {p0, v1, v0}, Ljava/util/Vector;->setElementAt(Ljava/lang/Object;I)V

    add-int/lit8 v0, p1, 0x1

    move v4, p1

    move v5, v0

    :goto_1
    if-gt v5, p2, :cond_5

    invoke-virtual {p0, v5}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lcom/dchoc/idead/isometric/IsometricObject;

    invoke-virtual {p0, p1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/isometric/IsometricObject;

    iget-object v6, v0, Lcom/dchoc/idead/isometric/IsometricObject;->mItem:Lcom/dchoc/idead/items/Item;

    iget-byte v6, v6, Lcom/dchoc/idead/items/Item;->mLayer:B

    iget-object v7, v1, Lcom/dchoc/idead/isometric/IsometricObject;->mItem:Lcom/dchoc/idead/items/Item;

    iget-byte v7, v7, Lcom/dchoc/idead/items/Item;->mLayer:B

    if-le v6, v7, :cond_1

    move v0, v3

    :goto_2
    if-eqz v0, :cond_6

    add-int/lit8 v0, v4, 0x1

    invoke-virtual {p0, v0}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p0, v5}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {p0, v4, v0}, Ljava/util/Vector;->setElementAt(Ljava/lang/Object;I)V

    invoke-virtual {p0, v1, v5}, Ljava/util/Vector;->setElementAt(Ljava/lang/Object;I)V

    :goto_3
    add-int/lit8 v1, v5, 0x1

    move v4, v0

    move v5, v1

    goto :goto_1

    :cond_1
    iget-object v6, v0, Lcom/dchoc/idead/isometric/IsometricObject;->mItem:Lcom/dchoc/idead/items/Item;

    iget-byte v6, v6, Lcom/dchoc/idead/items/Item;->mLayer:B

    iget-object v7, v1, Lcom/dchoc/idead/isometric/IsometricObject;->mItem:Lcom/dchoc/idead/items/Item;

    iget-byte v7, v7, Lcom/dchoc/idead/items/Item;->mLayer:B

    if-ge v6, v7, :cond_2

    move v0, v2

    goto :goto_2

    :cond_2
    iget-object v6, v0, Lcom/dchoc/idead/isometric/IsometricObject;->mPosition:Lcom/dchoc/math/Vec2;

    iget v6, v6, Lcom/dchoc/math/Vec2;->mY:F

    iget-object v7, v1, Lcom/dchoc/idead/isometric/IsometricObject;->mPosition:Lcom/dchoc/math/Vec2;

    iget v7, v7, Lcom/dchoc/math/Vec2;->mY:F

    cmpl-float v6, v6, v7

    if-gtz v6, :cond_3

    iget-object v6, v0, Lcom/dchoc/idead/isometric/IsometricObject;->mPosition:Lcom/dchoc/math/Vec2;

    iget v6, v6, Lcom/dchoc/math/Vec2;->mY:F

    iget-object v7, v1, Lcom/dchoc/idead/isometric/IsometricObject;->mPosition:Lcom/dchoc/math/Vec2;

    iget v7, v7, Lcom/dchoc/math/Vec2;->mY:F

    cmpl-float v6, v6, v7

    if-nez v6, :cond_4

    iget-object v0, v0, Lcom/dchoc/idead/isometric/IsometricObject;->mPosition:Lcom/dchoc/math/Vec2;

    iget v0, v0, Lcom/dchoc/math/Vec2;->mX:F

    iget-object v1, v1, Lcom/dchoc/idead/isometric/IsometricObject;->mPosition:Lcom/dchoc/math/Vec2;

    iget v1, v1, Lcom/dchoc/math/Vec2;->mX:F

    cmpg-float v0, v0, v1

    if-gez v0, :cond_4

    :cond_3
    move v0, v3

    goto :goto_2

    :cond_4
    move v0, v2

    goto :goto_2

    :cond_5
    invoke-virtual {p0, p1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p0, v4}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p0, v1, p1}, Ljava/util/Vector;->setElementAt(Ljava/lang/Object;I)V

    invoke-virtual {p0, v0, v4}, Ljava/util/Vector;->setElementAt(Ljava/lang/Object;I)V

    add-int/lit8 v0, v4, -0x1

    invoke-static {p0, p1, v0}, Lcom/dchoc/idead/isometric/IsometricScene;->quicksort(Ljava/util/Vector;II)V

    add-int/lit8 v0, v4, 0x1

    invoke-static {p0, v0, p2}, Lcom/dchoc/idead/isometric/IsometricScene;->quicksort(Ljava/util/Vector;II)V

    goto/16 :goto_0

    :cond_6
    move v0, v4

    goto :goto_3
.end method

.method private static sortByPosition(Ljava/util/Vector;)V
    .locals 5

    const/4 v0, 0x0

    sget-boolean v1, Lcom/dchoc/idead/tuner/Tuner;->SORT_SCENE_OBJECTS_USING_QUICKSORT:Z

    if-eqz v1, :cond_1

    invoke-virtual {p0}, Ljava/util/Vector;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-static {p0, v0, v1}, Lcom/dchoc/idead/isometric/IsometricScene;->quicksort(Ljava/util/Vector;II)V

    :cond_0
    return-void

    :cond_1
    move v1, v0

    :goto_0
    invoke-virtual {p0}, Ljava/util/Vector;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    if-ge v1, v0, :cond_0

    invoke-virtual {p0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/isometric/IsometricObject;

    add-int/lit8 v2, v1, 0x1

    move-object v3, v0

    :goto_1
    invoke-virtual {p0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v2, v0, :cond_3

    invoke-virtual {p0, v2}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/isometric/IsometricObject;

    invoke-static {v3, v0}, Lcom/dchoc/idead/isometric/IsometricScene;->isObjectFrontOf(Lcom/dchoc/idead/isometric/IsometricObject;Lcom/dchoc/idead/isometric/IsometricObject;)Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-virtual {p0, v0, v1}, Ljava/util/Vector;->setElementAt(Ljava/lang/Object;I)V

    invoke-virtual {p0, v3, v2}, Ljava/util/Vector;->setElementAt(Ljava/lang/Object;I)V

    move-object v3, v0

    :cond_2
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_1

    :cond_3
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0
.end method

.method private updateBreakableObjects()V
    .locals 10

    const-wide/32 v4, 0x5265c00

    const/4 v2, 0x0

    iget-wide v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mUpdateBreakbleObjects:J

    invoke-static {v0, v1}, Lcom/dchoc/idead/Time;->getTimestampDelta(J)J

    move-result-wide v0

    cmp-long v3, v0, v4

    if-gez v3, :cond_0

    :goto_0
    return-void

    :cond_0
    div-long/2addr v0, v4

    long-to-int v0, v0

    iget-object v1, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mObjects:[Ljava/util/Vector;

    const/4 v3, 0x5

    aget-object v5, v1, v3

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getCurrentLevel()Lcom/dchoc/idead/tuner/LevelDefinition;

    move-result-object v1

    invoke-virtual {v1}, Lcom/dchoc/idead/tuner/LevelDefinition;->getMaxZombie()I

    move-result v1

    mul-int/lit8 v1, v1, 0x28

    div-int/lit8 v1, v1, 0x64

    const/16 v3, 0x14

    invoke-static {v1, v3}, Ljava/lang/Math;->min(II)I

    move-result v1

    mul-int/2addr v0, v1

    const/16 v1, 0x2d

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-virtual {v5}, Ljava/util/Vector;->size()I

    move-result v0

    new-array v6, v0, [I

    move v0, v2

    :goto_1
    array-length v3, v6

    if-ge v0, v3, :cond_1

    aput v2, v6, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_1
    invoke-virtual {p0}, Lcom/dchoc/idead/isometric/IsometricScene;->getColumns()I

    move-result v0

    invoke-virtual {p0}, Lcom/dchoc/idead/isometric/IsometricScene;->getRows()I

    move-result v3

    mul-int v7, v0, v3

    move v3, v2

    move v4, v1

    :goto_2
    invoke-virtual {v5}, Ljava/util/Vector;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2

    if-lez v4, :cond_2

    if-ge v3, v7, :cond_2

    invoke-virtual {v5}, Ljava/util/Vector;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-static {v2, v0}, Lcom/dchoc/toolkit/ToolkitHelpers;->getRandomInt(II)I

    move-result v8

    invoke-virtual {v5, v8}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/objects/FenceObject;

    invoke-virtual {v0}, Lcom/dchoc/idead/objects/FenceObject;->getItem()Lcom/dchoc/idead/items/Item;

    move-result-object v1

    check-cast v1, Lcom/dchoc/idead/items/FenceItem;

    invoke-virtual {v0}, Lcom/dchoc/idead/objects/FenceObject;->getHealth()I

    move-result v0

    aget v9, v6, v8

    sub-int/2addr v0, v9

    if-lez v0, :cond_5

    aget v0, v6, v8

    const/4 v9, 0x2

    if-ge v0, v9, :cond_5

    invoke-virtual {v1}, Lcom/dchoc/idead/items/FenceItem;->getDamageProbability()I

    move-result v0

    const/16 v1, 0x64

    invoke-static {v2, v1}, Lcom/dchoc/toolkit/ToolkitHelpers;->getRandomInt(II)I

    move-result v1

    if-ge v0, v1, :cond_5

    aget v0, v6, v8

    add-int/lit8 v0, v0, 0x1

    aput v0, v6, v8

    add-int/lit8 v4, v4, -0x1

    move v1, v4

    :goto_3
    add-int/lit8 v0, v3, 0x1

    move v3, v0

    move v4, v1

    goto :goto_2

    :cond_2
    :goto_4
    invoke-virtual {v5}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v2, v0, :cond_4

    invoke-virtual {v5, v2}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/objects/FenceObject;

    aget v1, v6, v2

    invoke-virtual {v0, v1}, Lcom/dchoc/idead/objects/FenceObject;->reduceHealth(I)V

    invoke-virtual {v0}, Lcom/dchoc/idead/objects/FenceObject;->isAlive()Z

    move-result v1

    if-nez v1, :cond_3

    invoke-virtual {v0}, Lcom/dchoc/idead/objects/FenceObject;->getItem()Lcom/dchoc/idead/items/Item;

    move-result-object v1

    check-cast v1, Lcom/dchoc/idead/items/FenceItem;

    invoke-virtual {v1}, Lcom/dchoc/idead/items/FenceItem;->getDestrcutibleItem()I

    move-result v1

    invoke-static {v1}, Lcom/dchoc/idead/items/ItemManager;->getDestructible(I)Lcom/dchoc/idead/items/DestructibleItem;

    move-result-object v1

    invoke-virtual {v0}, Lcom/dchoc/idead/objects/FenceObject;->getX()F

    move-result v3

    invoke-virtual {v0}, Lcom/dchoc/idead/objects/FenceObject;->getY()F

    move-result v0

    invoke-virtual {p0, v1, v3, v0}, Lcom/dchoc/idead/isometric/IsometricScene;->createLoot(Lcom/dchoc/idead/items/DestructibleItem;FF)Lcom/dchoc/idead/objects/LootObject;

    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    :cond_4
    invoke-static {}, Lcom/dchoc/idead/Time;->getTimestamp()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mUpdateBreakbleObjects:J

    goto/16 :goto_0

    :cond_5
    move v1, v4

    goto :goto_3
.end method

.method private updateFences()V
    .locals 4

    const/4 v3, 0x5

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mObjects:[Ljava/util/Vector;

    aget-object v2, v0, v3

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mObjects:[Ljava/util/Vector;

    aget-object v0, v0, v3

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_0

    invoke-virtual {v2, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/objects/FenceObject;

    invoke-virtual {v0}, Lcom/dchoc/idead/objects/FenceObject;->updateEdges()V

    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0

    :cond_0
    return-void
.end method


# virtual methods
.method public addAlertedZombie(Lcom/dchoc/idead/characters/ZombieCharacter;)V
    .locals 3

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mAlertedZombies:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const v0, 0x7f040010

    invoke-static {v0}, Lcom/dchoc/iphonewrappers/iWrapper;->playSoundFx(I)V

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mAlertedZombies:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    const/16 v0, 0xb9b

    const/16 v1, 0x50

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Lcom/dchoc/idead/missions/MissionManager;->updateCounter(III)V

    :cond_0
    invoke-virtual {p0}, Lcom/dchoc/idead/isometric/IsometricScene;->setUpdateAlertedObjects()V

    return-void
.end method

.method public addFeedback(FF)V
    .locals 5

    const/4 v1, 0x0

    const/4 v0, 0x0

    move v2, v0

    :goto_0
    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mFeedbacks:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v2, v0, :cond_2

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mFeedbacks:Ljava/util/Vector;

    invoke-virtual {v0, v2}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/isometric/Feedback;

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/Feedback;->isActive()Z

    move-result v3

    if-nez v3, :cond_0

    invoke-virtual {v0, p1, p2}, Lcom/dchoc/idead/isometric/Feedback;->init(FF)V

    :goto_1
    return-void

    :cond_0
    if-eqz v1, :cond_1

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/Feedback;->getElapsedTime()I

    move-result v3

    invoke-virtual {v1}, Lcom/dchoc/idead/isometric/Feedback;->getElapsedTime()I

    move-result v4

    if-le v3, v4, :cond_4

    :cond_1
    :goto_2
    add-int/lit8 v1, v2, 0x1

    move v2, v1

    move-object v1, v0

    goto :goto_0

    :cond_2
    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mFeedbacks:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    const/16 v2, 0x8

    if-ge v0, v2, :cond_3

    new-instance v0, Lcom/dchoc/idead/isometric/Feedback;

    invoke-direct {v0}, Lcom/dchoc/idead/isometric/Feedback;-><init>()V

    invoke-virtual {v0, p1, p2}, Lcom/dchoc/idead/isometric/Feedback;->init(FF)V

    iget-object v1, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mFeedbacks:Ljava/util/Vector;

    invoke-virtual {v1, v0}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    goto :goto_1

    :cond_3
    invoke-virtual {v1, p1, p2}, Lcom/dchoc/idead/isometric/Feedback;->init(FF)V

    goto :goto_1

    :cond_4
    move-object v0, v1

    goto :goto_2
.end method

.method public addFenceAction(Lcom/dchoc/idead/player/NeighborProfile;I)V
    .locals 5

    const/4 v0, 0x5

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/isometric/IsometricScene;->getObjects(I)Ljava/util/Vector;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/objects/FenceObject;

    const-string v2, "Neighbours"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "fenceObject.getHealth() "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v0}, Lcom/dchoc/idead/objects/FenceObject;->getHealth()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    iget-object v2, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mCharacter:Lcom/dchoc/idead/characters/NeighborCharacter;

    invoke-virtual {v0, v2}, Lcom/dchoc/idead/objects/FenceObject;->canInteractWith(Lcom/dchoc/idead/characters/PlayerCharacter;)Z

    move-result v2

    if-nez v2, :cond_0

    const-string v2, "Neighbours"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "fenceObject.getHealth() getting new fence object "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v0}, Lcom/dchoc/idead/objects/FenceObject;->getHealth()I

    move-result v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {}, Lcom/dchoc/idead/isometric/IsometricScene;->getFenceIndex()I

    move-result v0

    invoke-virtual {v1, v0}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/objects/FenceObject;

    goto :goto_0

    :cond_0
    new-instance v1, Lcom/dchoc/idead/actions/ActionTarget;

    invoke-direct {v1, p1, v0}, Lcom/dchoc/idead/actions/ActionTarget;-><init>(Lcom/dchoc/idead/player/NeighborProfile;Lcom/dchoc/idead/isometric/IsometricObject;)V

    const/4 v0, 0x1

    invoke-virtual {v1, v0}, Lcom/dchoc/idead/actions/ActionTarget;->setStatus(I)V

    invoke-virtual {p1, v1}, Lcom/dchoc/idead/player/NeighborProfile;->addAction(Lcom/dchoc/idead/actions/ActionTarget;)V

    return-void
.end method

.method public addFloater(Ljava/lang/String;FF)V
    .locals 6

    const/4 v0, 0x0

    invoke-static {v0}, Lcom/dchoc/DCiDead;->getFont(I)Lcom/dchoc/imagefont/ImageFont;

    move-result-object v3

    const/4 v1, 0x0

    move v2, v0

    :goto_0
    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mFloaters:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v2, v0, :cond_2

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mFloaters:Ljava/util/Vector;

    invoke-virtual {v0, v2}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/isometric/Floater;

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/Floater;->isActive()Z

    move-result v4

    if-nez v4, :cond_0

    invoke-virtual {v0, p1, v3, p2, p3}, Lcom/dchoc/idead/isometric/Floater;->init(Ljava/lang/String;Lcom/dchoc/imagefont/ImageFont;FF)V

    :goto_1
    return-void

    :cond_0
    if-eqz v1, :cond_1

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/Floater;->getElapsedTime()I

    move-result v4

    invoke-virtual {v1}, Lcom/dchoc/idead/isometric/Floater;->getElapsedTime()I

    move-result v5

    if-le v4, v5, :cond_4

    :cond_1
    :goto_2
    add-int/lit8 v1, v2, 0x1

    move v2, v1

    move-object v1, v0

    goto :goto_0

    :cond_2
    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mFloaters:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    const/16 v2, 0x8

    if-ge v0, v2, :cond_3

    new-instance v0, Lcom/dchoc/idead/isometric/Floater;

    invoke-direct {v0}, Lcom/dchoc/idead/isometric/Floater;-><init>()V

    invoke-virtual {v0, p1, v3, p2, p3}, Lcom/dchoc/idead/isometric/Floater;->init(Ljava/lang/String;Lcom/dchoc/imagefont/ImageFont;FF)V

    iget-object v1, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mFloaters:Ljava/util/Vector;

    invoke-virtual {v1, v0}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    goto :goto_1

    :cond_3
    invoke-virtual {v1, p1, v3, p2, p3}, Lcom/dchoc/idead/isometric/Floater;->init(Ljava/lang/String;Lcom/dchoc/imagefont/ImageFont;FF)V

    goto :goto_1

    :cond_4
    move-object v0, v1

    goto :goto_2
.end method

.method public addLootAction(Lcom/dchoc/idead/player/NeighborProfile;I)V
    .locals 2

    const/4 v0, 0x3

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/isometric/IsometricScene;->getObjects(I)Ljava/util/Vector;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/objects/LootObject;

    new-instance v1, Lcom/dchoc/idead/actions/ActionTarget;

    invoke-direct {v1, p1, v0}, Lcom/dchoc/idead/actions/ActionTarget;-><init>(Lcom/dchoc/idead/player/NeighborProfile;Lcom/dchoc/idead/isometric/IsometricObject;)V

    const/4 v0, 0x1

    invoke-virtual {v1, v0}, Lcom/dchoc/idead/actions/ActionTarget;->setStatus(I)V

    invoke-virtual {p1, v1}, Lcom/dchoc/idead/player/NeighborProfile;->addAction(Lcom/dchoc/idead/actions/ActionTarget;)V

    return-void
.end method

.method public addObject(Lcom/dchoc/idead/isometric/IsometricObject;)V
    .locals 2

    if-nez p1, :cond_0

    :goto_0
    return-void

    :cond_0
    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mObjectsTree:Lcom/dchoc/collection/Quadtree;

    invoke-virtual {v0, p1}, Lcom/dchoc/collection/Quadtree;->add(Lcom/dchoc/collection/QuadtreeObject;)V

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mObjects:[Ljava/util/Vector;

    invoke-virtual {p1}, Lcom/dchoc/idead/isometric/IsometricObject;->getType()I

    move-result v1

    aget-object v0, v0, v1

    invoke-virtual {v0, p1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    goto :goto_0
.end method

.method public addZombieKillAction(Lcom/dchoc/idead/player/NeighborProfile;I)V
    .locals 3

    const-string v0, "Neighbours"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "IsoScene$addZombieKillAction profile "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p1}, Lcom/dchoc/idead/player/NeighborProfile;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/isometric/IsometricScene;->getObjects(I)Ljava/util/Vector;

    move-result-object v0

    :try_start_0
    invoke-virtual {v0, p2}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/characters/ZombieCharacter;

    new-instance v1, Lcom/dchoc/idead/actions/ActionTarget;

    invoke-direct {v1, p1, v0}, Lcom/dchoc/idead/actions/ActionTarget;-><init>(Lcom/dchoc/idead/player/NeighborProfile;Lcom/dchoc/idead/isometric/IsometricObject;)V

    const/4 v0, 0x1

    invoke-virtual {v1, v0}, Lcom/dchoc/idead/actions/ActionTarget;->setStatus(I)V

    invoke-virtual {p1, v1}, Lcom/dchoc/idead/player/NeighborProfile;->addAction(Lcom/dchoc/idead/actions/ActionTarget;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    return-void

    :catch_0
    move-exception v0

    const-string v0, "DEMO.AllJoynService"

    const-string v1, "No Zombie Charater found"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0
.end method

.method public areZombiesSpawning()Z
    .locals 5

    const/4 v1, 0x0

    :try_start_0
    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mObjects:[Ljava/util/Vector;

    const/4 v2, 0x2

    aget-object v3, v0, v2

    move v2, v1

    :goto_0
    invoke-virtual {v3}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v2, v0, :cond_1

    invoke-virtual {v3, v2}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/characters/ZombieCharacter;

    invoke-virtual {v0}, Lcom/dchoc/idead/characters/ZombieCharacter;->getState()I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-result v0

    const/4 v4, 0x6

    if-ne v0, v4, :cond_0

    const/4 v0, 0x1

    :goto_1
    return v0

    :cond_0
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_0

    :catch_0
    move-exception v0

    :cond_1
    move v0, v1

    goto :goto_1
.end method

.method public centerToObject(Lcom/dchoc/idead/isometric/IsometricObject;)V
    .locals 4

    const/high16 v3, 0x40000000    # 2.0f

    if-nez p1, :cond_0

    :goto_0
    return-void

    :cond_0
    invoke-virtual {p1}, Lcom/dchoc/idead/isometric/IsometricObject;->getBoundsX()F

    move-result v0

    invoke-virtual {p1}, Lcom/dchoc/idead/isometric/IsometricObject;->getBoundsWidth()F

    move-result v1

    div-float/2addr v1, v3

    add-float/2addr v0, v1

    invoke-virtual {p1}, Lcom/dchoc/idead/isometric/IsometricObject;->getBoundsY()F

    move-result v1

    invoke-virtual {p1}, Lcom/dchoc/idead/isometric/IsometricObject;->getBoundsHeight()F

    move-result v2

    div-float/2addr v2, v3

    add-float/2addr v1, v2

    iget-object v2, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mCamera:Lcom/dchoc/idead/isometric/Camera;

    invoke-virtual {v2}, Lcom/dchoc/idead/isometric/Camera;->getWidth()F

    move-result v2

    div-float/2addr v2, v3

    sub-float/2addr v0, v2

    iget-object v2, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mCamera:Lcom/dchoc/idead/isometric/Camera;

    invoke-virtual {v2}, Lcom/dchoc/idead/isometric/Camera;->getHeight()F

    move-result v2

    div-float/2addr v2, v3

    sub-float/2addr v1, v2

    iget-object v2, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mCamera:Lcom/dchoc/idead/isometric/Camera;

    invoke-virtual {v2, v0, v1}, Lcom/dchoc/idead/isometric/Camera;->moveTo(FF)V

    goto :goto_0
.end method

.method public centerToTile(Lcom/dchoc/idead/isometric/IsometricTile;F)V
    .locals 4

    const/high16 v3, 0x40000000    # 2.0f

    if-nez p1, :cond_0

    :goto_0
    return-void

    :cond_0
    invoke-virtual {p0, p2}, Lcom/dchoc/idead/isometric/IsometricScene;->setScale(F)V

    invoke-virtual {p1}, Lcom/dchoc/idead/isometric/IsometricTile;->getX()F

    move-result v0

    invoke-virtual {p1}, Lcom/dchoc/idead/isometric/IsometricTile;->getY()F

    move-result v1

    invoke-static {v0, v1}, Lcom/dchoc/idead/Transform;->toScreen(FF)Lcom/dchoc/math/Vec2;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/math/Vec2;->getX()F

    move-result v1

    iget-object v2, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mCamera:Lcom/dchoc/idead/isometric/Camera;

    invoke-virtual {v2}, Lcom/dchoc/idead/isometric/Camera;->getWidth()F

    move-result v2

    div-float/2addr v2, v3

    sub-float/2addr v1, v2

    invoke-virtual {v0}, Lcom/dchoc/math/Vec2;->getY()F

    move-result v0

    iget-object v2, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mCamera:Lcom/dchoc/idead/isometric/Camera;

    invoke-virtual {v2}, Lcom/dchoc/idead/isometric/Camera;->getHeight()F

    move-result v2

    div-float/2addr v2, v3

    sub-float/2addr v0, v2

    iget-object v2, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mCamera:Lcom/dchoc/idead/isometric/Camera;

    invoke-virtual {v2, v1, v0}, Lcom/dchoc/idead/isometric/Camera;->moveTo(FF)V

    goto :goto_0
.end method

.method public changeState(I)V
    .locals 3

    const/4 v2, 0x0

    const/4 v1, 0x0

    const/4 v0, 0x2

    if-eq p1, v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mSelectedObject:Lcom/dchoc/idead/isometric/IsometricObject;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mSelectedObject:Lcom/dchoc/idead/isometric/IsometricObject;

    invoke-virtual {v0, v1}, Lcom/dchoc/idead/isometric/IsometricObject;->setHighlighted(Z)V

    iput-object v2, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mSelectedObjectTile:Lcom/dchoc/idead/isometric/IsometricTile;

    iput-boolean v1, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mSelectedObjectAtValidPosition:Z

    iput-object v2, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mSelectedObject:Lcom/dchoc/idead/isometric/IsometricObject;

    :cond_0
    iput p1, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mState:I

    return-void
.end method

.method public checkSelectedObjectAtValidPosition()V
    .locals 4

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mSelectedObject:Lcom/dchoc/idead/isometric/IsometricObject;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mSelectedObject:Lcom/dchoc/idead/isometric/IsometricObject;

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricObject;->getX()F

    move-result v0

    iget-object v1, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mSelectedObject:Lcom/dchoc/idead/isometric/IsometricObject;

    invoke-virtual {v1}, Lcom/dchoc/idead/isometric/IsometricObject;->getY()F

    move-result v1

    iget-object v2, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mSelectedObject:Lcom/dchoc/idead/isometric/IsometricObject;

    invoke-virtual {v2}, Lcom/dchoc/idead/isometric/IsometricObject;->getItem()Lcom/dchoc/idead/items/Item;

    move-result-object v2

    iget-object v3, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mSelectedObject:Lcom/dchoc/idead/isometric/IsometricObject;

    invoke-static {v0, v1, v2, v3}, Lcom/dchoc/idead/isometric/IsometricUtils;->isPositionValidAt(FFLcom/dchoc/idead/items/Item;Lcom/dchoc/idead/isometric/IsometricObject;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mSelectedObjectAtValidPosition:Z

    iget-object v1, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mSelectedObject:Lcom/dchoc/idead/isometric/IsometricObject;

    const/4 v2, 0x1

    iget-boolean v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mSelectedObjectAtValidPosition:Z

    if-eqz v0, :cond_1

    const v0, -0x449f00a0

    :goto_0
    invoke-virtual {v1, v2, v0}, Lcom/dchoc/idead/isometric/IsometricObject;->setHighlighted(ZI)V

    :cond_0
    return-void

    :cond_1
    const v0, -0x44009fa0

    goto :goto_0
.end method

.method public clearObjectsPool()V
    .locals 2

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mObjectsPool:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mObjectsPool:Ljava/util/Vector;

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/isometric/IsometricObject;

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricObject;->getAnimations()Lcom/dchoc/idead/animation/Animations;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/animation/Animations;->remove()V

    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mObjectsPool:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->removeAllElements()V

    return-void
.end method

.method public createBossVendorZombie()V
    .locals 4

    const/4 v0, 0x2

    invoke-direct {p0, v0}, Lcom/dchoc/idead/isometric/IsometricScene;->createObject(I)Lcom/dchoc/idead/isometric/IsometricObject;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/characters/ZombieCharacter;

    sget-object v1, Lcom/dchoc/idead/isometric/IsometricScene;->zombieItemBossVendor:Lcom/dchoc/idead/items/ZombieItem;

    if-nez v1, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    sget-object v1, Lcom/dchoc/idead/isometric/IsometricScene;->zombieItemBossVendor:Lcom/dchoc/idead/items/ZombieItem;

    invoke-static {v1}, Lcom/dchoc/idead/isometric/IsometricUtils;->getRandomTile(Lcom/dchoc/idead/items/Item;)Lcom/dchoc/idead/isometric/IsometricTile;

    move-result-object v1

    if-nez v1, :cond_2

    invoke-direct {p0}, Lcom/dchoc/idead/isometric/IsometricScene;->getRandomTile()Lcom/dchoc/idead/isometric/IsometricTile;

    move-result-object v1

    :cond_2
    if-eqz v1, :cond_0

    invoke-virtual {v1}, Lcom/dchoc/idead/isometric/IsometricTile;->getX()F

    move-result v2

    invoke-virtual {v1}, Lcom/dchoc/idead/isometric/IsometricTile;->getY()F

    move-result v1

    sget-object v3, Lcom/dchoc/idead/isometric/IsometricScene;->zombieItemBossVendor:Lcom/dchoc/idead/items/ZombieItem;

    invoke-virtual {v0, v2, v1, v3}, Lcom/dchoc/idead/characters/ZombieCharacter;->init(FFLcom/dchoc/idead/items/ZombieItem;)V

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/isometric/IsometricScene;->addObject(Lcom/dchoc/idead/isometric/IsometricObject;)V

    invoke-virtual {v0}, Lcom/dchoc/idead/characters/ZombieCharacter;->respawn()V

    goto :goto_0
.end method

.method public createBossWeakZombie()V
    .locals 4

    const/4 v0, 0x2

    invoke-direct {p0, v0}, Lcom/dchoc/idead/isometric/IsometricScene;->createObject(I)Lcom/dchoc/idead/isometric/IsometricObject;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/characters/ZombieCharacter;

    sget-object v1, Lcom/dchoc/idead/isometric/IsometricScene;->zombieItemBossWeak:Lcom/dchoc/idead/items/ZombieItem;

    if-nez v1, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    sget-object v1, Lcom/dchoc/idead/isometric/IsometricScene;->zombieItemBossWeak:Lcom/dchoc/idead/items/ZombieItem;

    invoke-static {v1}, Lcom/dchoc/idead/isometric/IsometricUtils;->getRandomTile(Lcom/dchoc/idead/items/Item;)Lcom/dchoc/idead/isometric/IsometricTile;

    move-result-object v1

    if-nez v1, :cond_2

    invoke-direct {p0}, Lcom/dchoc/idead/isometric/IsometricScene;->getRandomTile()Lcom/dchoc/idead/isometric/IsometricTile;

    move-result-object v1

    :cond_2
    if-eqz v1, :cond_0

    invoke-virtual {v1}, Lcom/dchoc/idead/isometric/IsometricTile;->getX()F

    move-result v2

    invoke-virtual {v1}, Lcom/dchoc/idead/isometric/IsometricTile;->getY()F

    move-result v1

    sget-object v3, Lcom/dchoc/idead/isometric/IsometricScene;->zombieItemBossWeak:Lcom/dchoc/idead/items/ZombieItem;

    invoke-virtual {v0, v2, v1, v3}, Lcom/dchoc/idead/characters/ZombieCharacter;->init(FFLcom/dchoc/idead/items/ZombieItem;)V

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/isometric/IsometricScene;->addObject(Lcom/dchoc/idead/isometric/IsometricObject;)V

    invoke-virtual {v0}, Lcom/dchoc/idead/characters/ZombieCharacter;->respawn()V

    goto :goto_0
.end method

.method public createConstruction(Lcom/dchoc/idead/items/ConstructionItem;FF)Lcom/dchoc/idead/objects/ConstructionObject;
    .locals 1

    if-nez p1, :cond_0

    const/4 v0, 0x0

    :goto_0
    return-object v0

    :cond_0
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/dchoc/idead/isometric/IsometricScene;->createObject(I)Lcom/dchoc/idead/isometric/IsometricObject;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/objects/ConstructionObject;

    invoke-virtual {v0, p2, p3, p1}, Lcom/dchoc/idead/objects/ConstructionObject;->init(FFLcom/dchoc/idead/items/Item;)V

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/isometric/IsometricScene;->addObject(Lcom/dchoc/idead/isometric/IsometricObject;)V

    goto :goto_0
.end method

.method public createConstruction(Lcom/dchoc/idead/items/ConstructionItem;FFI)Lcom/dchoc/idead/objects/ConstructionObject;
    .locals 1

    if-nez p1, :cond_0

    const/4 v0, 0x0

    :goto_0
    return-object v0

    :cond_0
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/dchoc/idead/isometric/IsometricScene;->createObject(I)Lcom/dchoc/idead/isometric/IsometricObject;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/objects/ConstructionObject;

    invoke-virtual {v0, p2, p3, p1, p4}, Lcom/dchoc/idead/objects/ConstructionObject;->init(FFLcom/dchoc/idead/items/Item;I)V

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/isometric/IsometricScene;->addObject(Lcom/dchoc/idead/isometric/IsometricObject;)V

    goto :goto_0
.end method

.method public createConstructionZombie()V
    .locals 4

    const/4 v0, 0x2

    invoke-direct {p0, v0}, Lcom/dchoc/idead/isometric/IsometricScene;->createObject(I)Lcom/dchoc/idead/isometric/IsometricObject;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/characters/ZombieCharacter;

    sget-object v1, Lcom/dchoc/idead/isometric/IsometricScene;->zombieItemConstruction:Lcom/dchoc/idead/items/ZombieItem;

    invoke-static {v1}, Lcom/dchoc/idead/isometric/IsometricUtils;->getRandomTile(Lcom/dchoc/idead/items/Item;)Lcom/dchoc/idead/isometric/IsometricTile;

    move-result-object v1

    if-nez v1, :cond_0

    invoke-direct {p0}, Lcom/dchoc/idead/isometric/IsometricScene;->getRandomTile()Lcom/dchoc/idead/isometric/IsometricTile;

    move-result-object v1

    :cond_0
    if-nez v1, :cond_1

    :goto_0
    return-void

    :cond_1
    invoke-virtual {v1}, Lcom/dchoc/idead/isometric/IsometricTile;->getX()F

    move-result v2

    invoke-virtual {v1}, Lcom/dchoc/idead/isometric/IsometricTile;->getY()F

    move-result v1

    sget-object v3, Lcom/dchoc/idead/isometric/IsometricScene;->zombieItemConstruction:Lcom/dchoc/idead/items/ZombieItem;

    invoke-virtual {v0, v2, v1, v3}, Lcom/dchoc/idead/characters/ZombieCharacter;->init(FFLcom/dchoc/idead/items/ZombieItem;)V

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/isometric/IsometricScene;->addObject(Lcom/dchoc/idead/isometric/IsometricObject;)V

    invoke-virtual {v0}, Lcom/dchoc/idead/characters/ZombieCharacter;->respawn()V

    goto :goto_0
.end method

.method public createDecoration(Lcom/dchoc/idead/items/DecorationItem;FF)Lcom/dchoc/idead/objects/DecorationObject;
    .locals 1

    if-nez p1, :cond_0

    const/4 v0, 0x0

    :goto_0
    return-object v0

    :cond_0
    const/4 v0, 0x4

    invoke-direct {p0, v0}, Lcom/dchoc/idead/isometric/IsometricScene;->createObject(I)Lcom/dchoc/idead/isometric/IsometricObject;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/objects/DecorationObject;

    invoke-virtual {v0, p2, p3, p1}, Lcom/dchoc/idead/objects/DecorationObject;->init(FFLcom/dchoc/idead/items/DecorationItem;)V

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/isometric/IsometricScene;->addObject(Lcom/dchoc/idead/isometric/IsometricObject;)V

    goto :goto_0
.end method

.method public createFarmerZombie()V
    .locals 4

    const/4 v0, 0x2

    invoke-direct {p0, v0}, Lcom/dchoc/idead/isometric/IsometricScene;->createObject(I)Lcom/dchoc/idead/isometric/IsometricObject;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/characters/ZombieCharacter;

    sget-object v1, Lcom/dchoc/idead/isometric/IsometricScene;->zombieItemFarmer:Lcom/dchoc/idead/items/ZombieItem;

    invoke-static {v1}, Lcom/dchoc/idead/isometric/IsometricUtils;->getRandomTile(Lcom/dchoc/idead/items/Item;)Lcom/dchoc/idead/isometric/IsometricTile;

    move-result-object v1

    if-nez v1, :cond_0

    :goto_0
    return-void

    :cond_0
    invoke-virtual {v1}, Lcom/dchoc/idead/isometric/IsometricTile;->getX()F

    move-result v2

    invoke-virtual {v1}, Lcom/dchoc/idead/isometric/IsometricTile;->getY()F

    move-result v1

    sget-object v3, Lcom/dchoc/idead/isometric/IsometricScene;->zombieItemFarmer:Lcom/dchoc/idead/items/ZombieItem;

    invoke-virtual {v0, v2, v1, v3}, Lcom/dchoc/idead/characters/ZombieCharacter;->init(FFLcom/dchoc/idead/items/ZombieItem;)V

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/isometric/IsometricScene;->addObject(Lcom/dchoc/idead/isometric/IsometricObject;)V

    invoke-virtual {v0}, Lcom/dchoc/idead/characters/ZombieCharacter;->respawn()V

    goto :goto_0
.end method

.method public createFarming(Lcom/dchoc/idead/items/FarmingItem;FF)Lcom/dchoc/idead/objects/FarmingObject;
    .locals 1

    if-nez p1, :cond_0

    const/4 v0, 0x0

    :goto_0
    return-object v0

    :cond_0
    const/4 v0, 0x6

    invoke-direct {p0, v0}, Lcom/dchoc/idead/isometric/IsometricScene;->createObject(I)Lcom/dchoc/idead/isometric/IsometricObject;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/objects/FarmingObject;

    invoke-virtual {v0, p2, p3, p1}, Lcom/dchoc/idead/objects/FarmingObject;->init(FFLcom/dchoc/idead/items/FarmingItem;)V

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/isometric/IsometricScene;->addObject(Lcom/dchoc/idead/isometric/IsometricObject;)V

    goto :goto_0
.end method

.method public createFence(Lcom/dchoc/idead/items/FenceItem;FF)Lcom/dchoc/idead/objects/FenceObject;
    .locals 1

    if-nez p1, :cond_0

    const/4 v0, 0x0

    :goto_0
    return-object v0

    :cond_0
    const/4 v0, 0x5

    invoke-direct {p0, v0}, Lcom/dchoc/idead/isometric/IsometricScene;->createObject(I)Lcom/dchoc/idead/isometric/IsometricObject;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/objects/FenceObject;

    invoke-virtual {v0, p2, p3, p1}, Lcom/dchoc/idead/objects/FenceObject;->init(FFLcom/dchoc/idead/items/FenceItem;)V

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/isometric/IsometricScene;->addObject(Lcom/dchoc/idead/isometric/IsometricObject;)V

    goto :goto_0
.end method

.method public createFirefighterZombie()V
    .locals 4

    const/4 v0, 0x2

    invoke-direct {p0, v0}, Lcom/dchoc/idead/isometric/IsometricScene;->createObject(I)Lcom/dchoc/idead/isometric/IsometricObject;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/characters/ZombieCharacter;

    sget-object v1, Lcom/dchoc/idead/isometric/IsometricScene;->zombieItemFirefighter:Lcom/dchoc/idead/items/ZombieItem;

    invoke-static {v1}, Lcom/dchoc/idead/isometric/IsometricUtils;->getRandomTile(Lcom/dchoc/idead/items/Item;)Lcom/dchoc/idead/isometric/IsometricTile;

    move-result-object v1

    if-nez v1, :cond_0

    :goto_0
    return-void

    :cond_0
    invoke-virtual {v1}, Lcom/dchoc/idead/isometric/IsometricTile;->getX()F

    move-result v2

    invoke-virtual {v1}, Lcom/dchoc/idead/isometric/IsometricTile;->getY()F

    move-result v1

    sget-object v3, Lcom/dchoc/idead/isometric/IsometricScene;->zombieItemFirefighter:Lcom/dchoc/idead/items/ZombieItem;

    invoke-virtual {v0, v2, v1, v3}, Lcom/dchoc/idead/characters/ZombieCharacter;->init(FFLcom/dchoc/idead/items/ZombieItem;)V

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/isometric/IsometricScene;->addObject(Lcom/dchoc/idead/isometric/IsometricObject;)V

    invoke-virtual {v0}, Lcom/dchoc/idead/characters/ZombieCharacter;->respawn()V

    goto :goto_0
.end method

.method public createGasZombie()V
    .locals 4

    const/4 v0, 0x2

    invoke-direct {p0, v0}, Lcom/dchoc/idead/isometric/IsometricScene;->createObject(I)Lcom/dchoc/idead/isometric/IsometricObject;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/characters/ZombieCharacter;

    sget-object v1, Lcom/dchoc/idead/isometric/IsometricScene;->zombieItemGas:Lcom/dchoc/idead/items/ZombieItem;

    invoke-static {v1}, Lcom/dchoc/idead/isometric/IsometricUtils;->getRandomTile(Lcom/dchoc/idead/items/Item;)Lcom/dchoc/idead/isometric/IsometricTile;

    move-result-object v1

    if-nez v1, :cond_0

    :goto_0
    return-void

    :cond_0
    invoke-virtual {v1}, Lcom/dchoc/idead/isometric/IsometricTile;->getX()F

    move-result v2

    invoke-virtual {v1}, Lcom/dchoc/idead/isometric/IsometricTile;->getY()F

    move-result v1

    sget-object v3, Lcom/dchoc/idead/isometric/IsometricScene;->zombieItemGas:Lcom/dchoc/idead/items/ZombieItem;

    invoke-virtual {v0, v2, v1, v3}, Lcom/dchoc/idead/characters/ZombieCharacter;->init(FFLcom/dchoc/idead/items/ZombieItem;)V

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/isometric/IsometricScene;->addObject(Lcom/dchoc/idead/isometric/IsometricObject;)V

    invoke-virtual {v0}, Lcom/dchoc/idead/characters/ZombieCharacter;->respawn()V

    goto :goto_0
.end method

.method public createHillBillyZombie()V
    .locals 4

    const/4 v0, 0x2

    invoke-direct {p0, v0}, Lcom/dchoc/idead/isometric/IsometricScene;->createObject(I)Lcom/dchoc/idead/isometric/IsometricObject;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/characters/ZombieCharacter;

    sget-object v1, Lcom/dchoc/idead/isometric/IsometricScene;->zombieItemBossHillBilly:Lcom/dchoc/idead/items/ZombieItem;

    if-nez v1, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    sget-object v1, Lcom/dchoc/idead/isometric/IsometricScene;->zombieItemBossHillBilly:Lcom/dchoc/idead/items/ZombieItem;

    invoke-static {v1}, Lcom/dchoc/idead/isometric/IsometricUtils;->getRandomTile(Lcom/dchoc/idead/items/Item;)Lcom/dchoc/idead/isometric/IsometricTile;

    move-result-object v1

    if-nez v1, :cond_2

    invoke-direct {p0}, Lcom/dchoc/idead/isometric/IsometricScene;->getRandomTile()Lcom/dchoc/idead/isometric/IsometricTile;

    move-result-object v1

    :cond_2
    if-eqz v1, :cond_0

    invoke-virtual {v1}, Lcom/dchoc/idead/isometric/IsometricTile;->getX()F

    move-result v2

    invoke-virtual {v1}, Lcom/dchoc/idead/isometric/IsometricTile;->getY()F

    move-result v1

    sget-object v3, Lcom/dchoc/idead/isometric/IsometricScene;->zombieItemBossHillBilly:Lcom/dchoc/idead/items/ZombieItem;

    invoke-virtual {v0, v2, v1, v3}, Lcom/dchoc/idead/characters/ZombieCharacter;->init(FFLcom/dchoc/idead/items/ZombieItem;)V

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/isometric/IsometricScene;->addObject(Lcom/dchoc/idead/isometric/IsometricObject;)V

    invoke-virtual {v0}, Lcom/dchoc/idead/characters/ZombieCharacter;->respawn()V

    goto :goto_0
.end method

.method public createJanitorZombie()V
    .locals 4

    const/4 v0, 0x2

    invoke-direct {p0, v0}, Lcom/dchoc/idead/isometric/IsometricScene;->createObject(I)Lcom/dchoc/idead/isometric/IsometricObject;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/characters/ZombieCharacter;

    sget-object v1, Lcom/dchoc/idead/isometric/IsometricScene;->zombieItemJanitor:Lcom/dchoc/idead/items/ZombieItem;

    invoke-static {v1}, Lcom/dchoc/idead/isometric/IsometricUtils;->getRandomTile(Lcom/dchoc/idead/items/Item;)Lcom/dchoc/idead/isometric/IsometricTile;

    move-result-object v1

    if-nez v1, :cond_0

    :goto_0
    return-void

    :cond_0
    invoke-virtual {v1}, Lcom/dchoc/idead/isometric/IsometricTile;->getX()F

    move-result v2

    invoke-virtual {v1}, Lcom/dchoc/idead/isometric/IsometricTile;->getY()F

    move-result v1

    sget-object v3, Lcom/dchoc/idead/isometric/IsometricScene;->zombieItemJanitor:Lcom/dchoc/idead/items/ZombieItem;

    invoke-virtual {v0, v2, v1, v3}, Lcom/dchoc/idead/characters/ZombieCharacter;->init(FFLcom/dchoc/idead/items/ZombieItem;)V

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/isometric/IsometricScene;->addObject(Lcom/dchoc/idead/isometric/IsometricObject;)V

    invoke-virtual {v0}, Lcom/dchoc/idead/characters/ZombieCharacter;->respawn()V

    goto :goto_0
.end method

.method public createLoot(Lcom/dchoc/idead/items/DestructibleItem;FF)Lcom/dchoc/idead/objects/LootObject;
    .locals 1

    if-nez p1, :cond_0

    const/4 v0, 0x0

    :goto_0
    return-object v0

    :cond_0
    const/4 v0, 0x3

    invoke-direct {p0, v0}, Lcom/dchoc/idead/isometric/IsometricScene;->createObject(I)Lcom/dchoc/idead/isometric/IsometricObject;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/objects/LootObject;

    invoke-virtual {v0, p2, p3, p1}, Lcom/dchoc/idead/objects/LootObject;->init(FFLcom/dchoc/idead/items/DestructibleItem;)V

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/isometric/IsometricScene;->addObject(Lcom/dchoc/idead/isometric/IsometricObject;)V

    goto :goto_0
.end method

.method public createMilitaryZombie()V
    .locals 5

    const/4 v4, 0x2

    invoke-direct {p0, v4}, Lcom/dchoc/idead/isometric/IsometricScene;->createObject(I)Lcom/dchoc/idead/isometric/IsometricObject;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/characters/ZombieCharacter;

    sget-object v1, Lcom/dchoc/idead/isometric/IsometricScene;->zombieItemMilitary:Lcom/dchoc/idead/items/ZombieItem;

    if-nez v1, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    sget-object v1, Lcom/dchoc/idead/isometric/IsometricScene;->zombieItemMilitary:Lcom/dchoc/idead/items/ZombieItem;

    invoke-static {v1}, Lcom/dchoc/idead/isometric/IsometricUtils;->getRandomTile(Lcom/dchoc/idead/items/Item;)Lcom/dchoc/idead/isometric/IsometricTile;

    move-result-object v1

    if-nez v1, :cond_2

    invoke-direct {p0}, Lcom/dchoc/idead/isometric/IsometricScene;->getRandomTile()Lcom/dchoc/idead/isometric/IsometricTile;

    move-result-object v1

    :cond_2
    if-eqz v1, :cond_0

    invoke-virtual {v1}, Lcom/dchoc/idead/isometric/IsometricTile;->getX()F

    move-result v2

    invoke-virtual {v1}, Lcom/dchoc/idead/isometric/IsometricTile;->getY()F

    move-result v1

    sget-object v3, Lcom/dchoc/idead/isometric/IsometricScene;->zombieItemMilitary:Lcom/dchoc/idead/items/ZombieItem;

    invoke-virtual {v0, v2, v1, v3}, Lcom/dchoc/idead/characters/ZombieCharacter;->init(FFLcom/dchoc/idead/items/ZombieItem;)V

    const/4 v1, 0x0

    invoke-static {v1, v4}, Lcom/dchoc/toolkit/ToolkitHelpers;->getRandomInt(II)I

    move-result v1

    const/16 v2, 0xc9d

    invoke-static {v2}, Lcom/dchoc/idead/missions/MissionManager;->getMission(I)Lcom/dchoc/idead/missions/Mission;

    move-result-object v2

    invoke-virtual {v2}, Lcom/dchoc/idead/missions/Mission;->getState()I

    move-result v3

    if-ne v3, v4, :cond_3

    invoke-virtual {v2}, Lcom/dchoc/idead/missions/Mission;->getState()I

    move-result v2

    const/4 v3, 0x3

    if-eq v2, v3, :cond_3

    packed-switch v1, :pswitch_data_0

    :cond_3
    :goto_1
    const/16 v2, 0xc9f

    invoke-static {v2}, Lcom/dchoc/idead/missions/MissionManager;->getMission(I)Lcom/dchoc/idead/missions/Mission;

    move-result-object v2

    invoke-virtual {v2}, Lcom/dchoc/idead/missions/Mission;->isCompleted()Z

    move-result v3

    if-nez v3, :cond_4

    invoke-virtual {v2}, Lcom/dchoc/idead/missions/Mission;->getState()I

    move-result v2

    if-ne v2, v4, :cond_5

    :cond_4
    packed-switch v1, :pswitch_data_1

    :cond_5
    :goto_2
    invoke-virtual {p0, v0}, Lcom/dchoc/idead/isometric/IsometricScene;->addObject(Lcom/dchoc/idead/isometric/IsometricObject;)V

    invoke-virtual {v0}, Lcom/dchoc/idead/characters/ZombieCharacter;->respawn()V

    goto :goto_0

    :pswitch_0
    sget-object v2, Lcom/dchoc/idead/isometric/IsometricScene;->itemBlueCard:Lcom/dchoc/idead/items/CollectibleItem;

    invoke-virtual {v0, v2}, Lcom/dchoc/idead/characters/ZombieCharacter;->setRewardItem(Lcom/dchoc/idead/items/Item;)V

    goto :goto_1

    :pswitch_1
    sget-object v2, Lcom/dchoc/idead/isometric/IsometricScene;->itemRedCard:Lcom/dchoc/idead/items/CollectibleItem;

    invoke-virtual {v0, v2}, Lcom/dchoc/idead/characters/ZombieCharacter;->setRewardItem(Lcom/dchoc/idead/items/Item;)V

    goto :goto_1

    :pswitch_2
    sget-object v2, Lcom/dchoc/idead/isometric/IsometricScene;->itemGreenCard:Lcom/dchoc/idead/items/CollectibleItem;

    invoke-virtual {v0, v2}, Lcom/dchoc/idead/characters/ZombieCharacter;->setRewardItem(Lcom/dchoc/idead/items/Item;)V

    goto :goto_1

    :pswitch_3
    sget-object v1, Lcom/dchoc/idead/isometric/IsometricScene;->itemPetriDish:Lcom/dchoc/idead/items/CollectibleItem;

    invoke-virtual {v0, v1}, Lcom/dchoc/idead/characters/ZombieCharacter;->setRewardItem(Lcom/dchoc/idead/items/Item;)V

    goto :goto_2

    :pswitch_4
    sget-object v1, Lcom/dchoc/idead/isometric/IsometricScene;->itemDropper:Lcom/dchoc/idead/items/CollectibleItem;

    invoke-virtual {v0, v1}, Lcom/dchoc/idead/characters/ZombieCharacter;->setRewardItem(Lcom/dchoc/idead/items/Item;)V

    goto :goto_2

    :pswitch_5
    sget-object v1, Lcom/dchoc/idead/isometric/IsometricScene;->itemTestTube:Lcom/dchoc/idead/items/CollectibleItem;

    invoke-virtual {v0, v1}, Lcom/dchoc/idead/characters/ZombieCharacter;->setRewardItem(Lcom/dchoc/idead/items/Item;)V

    goto :goto_2

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
        :pswitch_2
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x0
        :pswitch_3
        :pswitch_4
        :pswitch_5
    .end packed-switch
.end method

.method public createNeighbor(Lcom/dchoc/idead/player/NeighborProfile;Lcom/dchoc/idead/player/AvatarDescription;FF)Lcom/dchoc/idead/characters/NeighborCharacter;
    .locals 6

    if-eqz p1, :cond_0

    if-nez p2, :cond_1

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return-object v0

    :cond_1
    invoke-virtual {p2}, Lcom/dchoc/idead/player/AvatarDescription;->getGender()I

    move-result v0

    invoke-static {v0}, Lcom/dchoc/idead/items/ItemManager;->getPlayer(I)Lcom/dchoc/idead/items/PlayerItem;

    move-result-object v3

    const/4 v0, 0x7

    invoke-direct {p0, v0}, Lcom/dchoc/idead/isometric/IsometricScene;->createObject(I)Lcom/dchoc/idead/isometric/IsometricObject;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/characters/NeighborCharacter;

    move v1, p3

    move v2, p4

    move-object v4, p1

    move-object v5, p2

    invoke-virtual/range {v0 .. v5}, Lcom/dchoc/idead/characters/NeighborCharacter;->init(FFLcom/dchoc/idead/items/PlayerItem;Lcom/dchoc/idead/player/NeighborProfile;Lcom/dchoc/idead/player/AvatarDescription;)V

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/isometric/IsometricScene;->addObject(Lcom/dchoc/idead/isometric/IsometricObject;)V

    goto :goto_0
.end method

.method public createNeighborCharacter(Ljava/lang/String;)V
    .locals 5

    const/high16 v4, 0x42480000    # 50.0f

    const/16 v0, 0x12

    invoke-static {v0}, Lcom/dchoc/hud/WindowManager;->getWindow(I)Lcom/dchoc/windows/Window;

    move-result-object v0

    check-cast v0, Lcom/dchoc/windows/WindowSocial;

    invoke-virtual {v0, p1}, Lcom/dchoc/windows/WindowSocial;->getNeighbor(Ljava/lang/String;)Lcom/dchoc/idead/player/NeighborProfile;

    move-result-object v0

    iget-object v1, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mPlayer:Lcom/dchoc/idead/characters/PlayerCharacter;

    invoke-virtual {v1}, Lcom/dchoc/idead/characters/PlayerCharacter;->getAvatar()Lcom/dchoc/idead/player/AvatarDescription;

    move-result-object v1

    iget-object v2, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mPlayer:Lcom/dchoc/idead/characters/PlayerCharacter;

    invoke-virtual {v2}, Lcom/dchoc/idead/characters/PlayerCharacter;->getX()F

    move-result v2

    add-float/2addr v2, v4

    iget-object v3, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mPlayer:Lcom/dchoc/idead/characters/PlayerCharacter;

    invoke-virtual {v3}, Lcom/dchoc/idead/characters/PlayerCharacter;->getY()F

    move-result v3

    add-float/2addr v3, v4

    invoke-virtual {p0, v0, v1, v2, v3}, Lcom/dchoc/idead/isometric/IsometricScene;->createNeighbor(Lcom/dchoc/idead/player/NeighborProfile;Lcom/dchoc/idead/player/AvatarDescription;FF)Lcom/dchoc/idead/characters/NeighborCharacter;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mCharacter:Lcom/dchoc/idead/characters/NeighborCharacter;

    return-void
.end method

.method public createObject(Lcom/dchoc/idead/items/Item;FF)Lcom/dchoc/idead/isometric/IsometricObject;
    .locals 2

    const/4 v0, 0x0

    if-nez p1, :cond_1

    :cond_0
    :goto_0
    return-object v0

    :cond_1
    invoke-virtual {p1}, Lcom/dchoc/idead/items/Item;->getType()I

    move-result v1

    sparse-switch v1, :sswitch_data_0

    :goto_1
    if-eqz v0, :cond_0

    goto :goto_0

    :sswitch_0
    move-object v0, p1

    check-cast v0, Lcom/dchoc/idead/items/DestructibleItem;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/DestructibleItem;->isZombie()Z

    move-result v1

    if-eqz v1, :cond_2

    check-cast p1, Lcom/dchoc/idead/items/ZombieItem;

    invoke-virtual {p0, p1, p2, p3}, Lcom/dchoc/idead/isometric/IsometricScene;->createZombie(Lcom/dchoc/idead/items/ZombieItem;FF)Lcom/dchoc/idead/characters/ZombieCharacter;

    move-result-object v0

    goto :goto_1

    :cond_2
    invoke-virtual {p0, v0, p2, p3}, Lcom/dchoc/idead/isometric/IsometricScene;->createLoot(Lcom/dchoc/idead/items/DestructibleItem;FF)Lcom/dchoc/idead/objects/LootObject;

    move-result-object v0

    goto :goto_1

    :sswitch_1
    check-cast p1, Lcom/dchoc/idead/items/DecorationItem;

    invoke-virtual {p0, p1, p2, p3}, Lcom/dchoc/idead/isometric/IsometricScene;->createDecoration(Lcom/dchoc/idead/items/DecorationItem;FF)Lcom/dchoc/idead/objects/DecorationObject;

    move-result-object v0

    goto :goto_1

    :sswitch_2
    check-cast p1, Lcom/dchoc/idead/items/ConstructionItem;

    invoke-virtual {p0, p1, p2, p3}, Lcom/dchoc/idead/isometric/IsometricScene;->createConstruction(Lcom/dchoc/idead/items/ConstructionItem;FF)Lcom/dchoc/idead/objects/ConstructionObject;

    move-result-object v0

    goto :goto_1

    :sswitch_3
    check-cast p1, Lcom/dchoc/idead/items/FenceItem;

    invoke-virtual {p0, p1, p2, p3}, Lcom/dchoc/idead/isometric/IsometricScene;->createFence(Lcom/dchoc/idead/items/FenceItem;FF)Lcom/dchoc/idead/objects/FenceObject;

    move-result-object v0

    goto :goto_1

    :sswitch_4
    check-cast p1, Lcom/dchoc/idead/items/FarmingItem;

    invoke-virtual {p0, p1, p2, p3}, Lcom/dchoc/idead/isometric/IsometricScene;->createFarming(Lcom/dchoc/idead/items/FarmingItem;FF)Lcom/dchoc/idead/objects/FarmingObject;

    move-result-object v0

    goto :goto_1

    nop

    :sswitch_data_0
    .sparse-switch
        0x32 -> :sswitch_0
        0x93 -> :sswitch_2
        0x195 -> :sswitch_1
        0x450 -> :sswitch_3
        0x62f -> :sswitch_4
    .end sparse-switch
.end method

.method public createPages()V
    .locals 4

    const/4 v0, 0x3

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/isometric/IsometricScene;->getObjects(I)Ljava/util/Vector;

    invoke-direct {p0, v0}, Lcom/dchoc/idead/isometric/IsometricScene;->createObject(I)Lcom/dchoc/idead/isometric/IsometricObject;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/objects/LootObject;

    sget-object v1, Lcom/dchoc/idead/isometric/IsometricScene;->itemPaper:Lcom/dchoc/idead/items/DestructibleItem;

    invoke-static {v1}, Lcom/dchoc/idead/isometric/IsometricUtils;->getRandomTile(Lcom/dchoc/idead/items/Item;)Lcom/dchoc/idead/isometric/IsometricTile;

    move-result-object v1

    if-nez v1, :cond_0

    invoke-direct {p0}, Lcom/dchoc/idead/isometric/IsometricScene;->getRandomTile()Lcom/dchoc/idead/isometric/IsometricTile;

    move-result-object v1

    :cond_0
    if-nez v1, :cond_1

    :goto_0
    return-void

    :cond_1
    invoke-virtual {v1}, Lcom/dchoc/idead/isometric/IsometricTile;->getX()F

    move-result v2

    invoke-virtual {v1}, Lcom/dchoc/idead/isometric/IsometricTile;->getY()F

    move-result v1

    sget-object v3, Lcom/dchoc/idead/isometric/IsometricScene;->itemPaper:Lcom/dchoc/idead/items/DestructibleItem;

    invoke-virtual {v0, v2, v1, v3}, Lcom/dchoc/idead/objects/LootObject;->init(FFLcom/dchoc/idead/items/DestructibleItem;)V

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/isometric/IsometricScene;->addObject(Lcom/dchoc/idead/isometric/IsometricObject;)V

    goto :goto_0
.end method

.method public createPineMartZombie()V
    .locals 4

    const/4 v0, 0x2

    invoke-direct {p0, v0}, Lcom/dchoc/idead/isometric/IsometricScene;->createObject(I)Lcom/dchoc/idead/isometric/IsometricObject;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/characters/ZombieCharacter;

    sget-object v1, Lcom/dchoc/idead/isometric/IsometricScene;->zombieItemPineMart:Lcom/dchoc/idead/items/ZombieItem;

    invoke-static {v1}, Lcom/dchoc/idead/isometric/IsometricUtils;->getRandomTile(Lcom/dchoc/idead/items/Item;)Lcom/dchoc/idead/isometric/IsometricTile;

    move-result-object v1

    if-nez v1, :cond_0

    :goto_0
    return-void

    :cond_0
    invoke-virtual {v1}, Lcom/dchoc/idead/isometric/IsometricTile;->getX()F

    move-result v2

    invoke-virtual {v1}, Lcom/dchoc/idead/isometric/IsometricTile;->getY()F

    move-result v1

    sget-object v3, Lcom/dchoc/idead/isometric/IsometricScene;->zombieItemPineMart:Lcom/dchoc/idead/items/ZombieItem;

    invoke-virtual {v0, v2, v1, v3}, Lcom/dchoc/idead/characters/ZombieCharacter;->init(FFLcom/dchoc/idead/items/ZombieItem;)V

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/isometric/IsometricScene;->addObject(Lcom/dchoc/idead/isometric/IsometricObject;)V

    invoke-virtual {v0}, Lcom/dchoc/idead/characters/ZombieCharacter;->respawn()V

    goto :goto_0
.end method

.method public createPlayer(Lcom/dchoc/idead/player/AvatarDescription;FFZ)Lcom/dchoc/idead/characters/PlayerCharacter;
    .locals 3

    const/4 v2, 0x1

    if-nez p1, :cond_1

    const/4 v0, 0x0

    :cond_0
    :goto_0
    return-object v0

    :cond_1
    invoke-virtual {p1}, Lcom/dchoc/idead/player/AvatarDescription;->getGender()I

    move-result v0

    invoke-static {v0}, Lcom/dchoc/idead/items/ItemManager;->getPlayer(I)Lcom/dchoc/idead/items/PlayerItem;

    move-result-object v1

    invoke-direct {p0, v2}, Lcom/dchoc/idead/isometric/IsometricScene;->createObject(I)Lcom/dchoc/idead/isometric/IsometricObject;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/characters/PlayerCharacter;

    invoke-virtual {v0, p2, p3, v1, p1}, Lcom/dchoc/idead/characters/PlayerCharacter;->init(FFLcom/dchoc/idead/items/PlayerItem;Lcom/dchoc/idead/player/AvatarDescription;)V

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/isometric/IsometricScene;->addObject(Lcom/dchoc/idead/isometric/IsometricObject;)V

    if-eqz p4, :cond_0

    iget-object v1, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mPlayer:Lcom/dchoc/idead/characters/PlayerCharacter;

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mPlayer:Lcom/dchoc/idead/characters/PlayerCharacter;

    invoke-virtual {v1, v2}, Lcom/dchoc/idead/characters/PlayerCharacter;->cancelActions(Z)V

    :cond_2
    iput-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mPlayer:Lcom/dchoc/idead/characters/PlayerCharacter;

    iget-object v1, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mPlayer:Lcom/dchoc/idead/characters/PlayerCharacter;

    invoke-virtual {p0, v1}, Lcom/dchoc/idead/isometric/IsometricScene;->centerToObject(Lcom/dchoc/idead/isometric/IsometricObject;)V

    goto :goto_0
.end method

.method public createPlumberZombie()V
    .locals 4

    const/4 v0, 0x2

    invoke-direct {p0, v0}, Lcom/dchoc/idead/isometric/IsometricScene;->createObject(I)Lcom/dchoc/idead/isometric/IsometricObject;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/characters/ZombieCharacter;

    sget-object v1, Lcom/dchoc/idead/isometric/IsometricScene;->zombieItemPlumber:Lcom/dchoc/idead/items/ZombieItem;

    invoke-static {v1}, Lcom/dchoc/idead/isometric/IsometricUtils;->getRandomTile(Lcom/dchoc/idead/items/Item;)Lcom/dchoc/idead/isometric/IsometricTile;

    move-result-object v1

    if-nez v1, :cond_0

    :goto_0
    return-void

    :cond_0
    invoke-virtual {v1}, Lcom/dchoc/idead/isometric/IsometricTile;->getX()F

    move-result v2

    invoke-virtual {v1}, Lcom/dchoc/idead/isometric/IsometricTile;->getY()F

    move-result v1

    sget-object v3, Lcom/dchoc/idead/isometric/IsometricScene;->zombieItemPlumber:Lcom/dchoc/idead/items/ZombieItem;

    invoke-virtual {v0, v2, v1, v3}, Lcom/dchoc/idead/characters/ZombieCharacter;->init(FFLcom/dchoc/idead/items/ZombieItem;)V

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/isometric/IsometricScene;->addObject(Lcom/dchoc/idead/isometric/IsometricObject;)V

    invoke-virtual {v0}, Lcom/dchoc/idead/characters/ZombieCharacter;->respawn()V

    goto :goto_0
.end method

.method public createSalesmanZombie()V
    .locals 4

    const/4 v0, 0x2

    invoke-direct {p0, v0}, Lcom/dchoc/idead/isometric/IsometricScene;->createObject(I)Lcom/dchoc/idead/isometric/IsometricObject;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/characters/ZombieCharacter;

    sget-object v1, Lcom/dchoc/idead/isometric/IsometricScene;->zombieItemSalesman:Lcom/dchoc/idead/items/ZombieItem;

    invoke-static {v1}, Lcom/dchoc/idead/isometric/IsometricUtils;->getRandomTile(Lcom/dchoc/idead/items/Item;)Lcom/dchoc/idead/isometric/IsometricTile;

    move-result-object v1

    if-nez v1, :cond_0

    :goto_0
    return-void

    :cond_0
    invoke-virtual {v1}, Lcom/dchoc/idead/isometric/IsometricTile;->getX()F

    move-result v2

    invoke-virtual {v1}, Lcom/dchoc/idead/isometric/IsometricTile;->getY()F

    move-result v1

    sget-object v3, Lcom/dchoc/idead/isometric/IsometricScene;->zombieItemSalesman:Lcom/dchoc/idead/items/ZombieItem;

    invoke-virtual {v0, v2, v1, v3}, Lcom/dchoc/idead/characters/ZombieCharacter;->init(FFLcom/dchoc/idead/items/ZombieItem;)V

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/isometric/IsometricScene;->addObject(Lcom/dchoc/idead/isometric/IsometricObject;)V

    invoke-virtual {v0}, Lcom/dchoc/idead/characters/ZombieCharacter;->respawn()V

    goto :goto_0
.end method

.method public createWaitressZombie()V
    .locals 4

    const/4 v0, 0x2

    invoke-direct {p0, v0}, Lcom/dchoc/idead/isometric/IsometricScene;->createObject(I)Lcom/dchoc/idead/isometric/IsometricObject;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/characters/ZombieCharacter;

    sget-object v1, Lcom/dchoc/idead/isometric/IsometricScene;->zombieItemWaitress:Lcom/dchoc/idead/items/ZombieItem;

    invoke-static {v1}, Lcom/dchoc/idead/isometric/IsometricUtils;->getRandomTile(Lcom/dchoc/idead/items/Item;)Lcom/dchoc/idead/isometric/IsometricTile;

    move-result-object v1

    if-nez v1, :cond_0

    :goto_0
    return-void

    :cond_0
    invoke-virtual {v1}, Lcom/dchoc/idead/isometric/IsometricTile;->getX()F

    move-result v2

    invoke-virtual {v1}, Lcom/dchoc/idead/isometric/IsometricTile;->getY()F

    move-result v1

    sget-object v3, Lcom/dchoc/idead/isometric/IsometricScene;->zombieItemWaitress:Lcom/dchoc/idead/items/ZombieItem;

    invoke-virtual {v0, v2, v1, v3}, Lcom/dchoc/idead/characters/ZombieCharacter;->init(FFLcom/dchoc/idead/items/ZombieItem;)V

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/isometric/IsometricScene;->addObject(Lcom/dchoc/idead/isometric/IsometricObject;)V

    invoke-virtual {v0}, Lcom/dchoc/idead/characters/ZombieCharacter;->respawn()V

    goto :goto_0
.end method

.method public createZombie(Lcom/dchoc/idead/items/ZombieItem;FF)Lcom/dchoc/idead/characters/ZombieCharacter;
    .locals 1

    if-nez p1, :cond_0

    const/4 v0, 0x0

    :goto_0
    return-object v0

    :cond_0
    const/4 v0, 0x2

    invoke-direct {p0, v0}, Lcom/dchoc/idead/isometric/IsometricScene;->createObject(I)Lcom/dchoc/idead/isometric/IsometricObject;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/characters/ZombieCharacter;

    invoke-virtual {v0, p2, p3, p1}, Lcom/dchoc/idead/characters/ZombieCharacter;->init(FFLcom/dchoc/idead/items/ZombieItem;)V

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/isometric/IsometricScene;->addObject(Lcom/dchoc/idead/isometric/IsometricObject;)V

    goto :goto_0
.end method

.method public doDraw()V
    .locals 7

    const/high16 v6, 0x3f800000    # 1.0f

    const/4 v2, 0x0

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    iget-short v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mDrawID:S

    add-int/lit8 v0, v0, 0x1

    int-to-short v0, v0

    iput-short v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mDrawID:S

    iget-short v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mVisibleID:S

    add-int/lit8 v0, v0, 0x1

    int-to-short v0, v0

    iput-short v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mVisibleID:S

    invoke-virtual {p0}, Lcom/dchoc/idead/isometric/IsometricScene;->drawBackground()V

    iget v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mScale:F

    iget v1, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mScale:F

    invoke-static {v0, v1}, Lcom/dchoc/opengl/OGL;->setScreenScale(FF)V

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mFloor:Lcom/dchoc/idead/isometric/IsometricFloor;

    iget-object v1, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mCamera:Lcom/dchoc/idead/isometric/Camera;

    invoke-virtual {v0, v1}, Lcom/dchoc/idead/isometric/IsometricFloor;->doDraw(Lcom/dchoc/idead/isometric/Camera;)V

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mObjectsQuery:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->removeAllElements()V

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mObjectsTree:Lcom/dchoc/collection/Quadtree;

    iget-object v1, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mCamera:Lcom/dchoc/idead/isometric/Camera;

    iget-object v3, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mObjectsQuery:Ljava/util/Vector;

    invoke-virtual {v0, v1, v3}, Lcom/dchoc/collection/Quadtree;->query(Lcom/dchoc/math/Rect2;Ljava/util/Vector;)V

    move v1, v2

    :goto_0
    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mObjectsQuery:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mObjectsQuery:Ljava/util/Vector;

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/isometric/IsometricObject;

    iget-short v3, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mVisibleID:S

    invoke-virtual {v0, v3}, Lcom/dchoc/idead/isometric/IsometricObject;->setVisibleId(S)V

    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mObjectsQuery:Ljava/util/Vector;

    invoke-static {v0}, Lcom/dchoc/idead/isometric/IsometricScene;->sortByPosition(Ljava/util/Vector;)V

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mDeferredObjects:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->removeAllElements()V

    move v1, v2

    :goto_1
    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mObjectsQuery:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_4

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mObjectsQuery:Ljava/util/Vector;

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/isometric/IsometricObject;

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricObject;->getTile()Lcom/dchoc/idead/isometric/IsometricTile;

    move-result-object v3

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricObject;->getLayer()I

    move-result v4

    invoke-virtual {v3, v4}, Lcom/dchoc/idead/isometric/IsometricTile;->getDeferring(I)Lcom/dchoc/idead/isometric/IsometricObject;

    move-result-object v3

    if-eqz v3, :cond_1

    invoke-virtual {v3}, Lcom/dchoc/idead/isometric/IsometricObject;->getVisibleId()S

    move-result v4

    iget-short v5, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mVisibleID:S

    if-eq v4, v5, :cond_1

    iget-short v4, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mDrawID:S

    invoke-virtual {v3, v4}, Lcom/dchoc/idead/isometric/IsometricObject;->setDrawId(S)V

    :cond_1
    if-eqz v3, :cond_3

    invoke-virtual {v3}, Lcom/dchoc/idead/isometric/IsometricObject;->getDrawId()S

    move-result v3

    iget-short v4, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mDrawID:S

    if-eq v3, v4, :cond_3

    iget-object v3, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mDeferredObjects:Ljava/util/Vector;

    invoke-virtual {v3, v0}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    :cond_2
    :goto_2
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_1

    :cond_3
    iget-object v3, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mCamera:Lcom/dchoc/idead/isometric/Camera;

    invoke-virtual {v0, v3}, Lcom/dchoc/idead/isometric/IsometricObject;->doDraw(Lcom/dchoc/idead/isometric/Camera;)V

    iget-short v3, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mDrawID:S

    invoke-virtual {v0, v3}, Lcom/dchoc/idead/isometric/IsometricObject;->setDrawId(S)V

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricObject;->isDeferring()Z

    move-result v3

    if-eqz v3, :cond_2

    iget-object v3, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mDeferredObjects:Ljava/util/Vector;

    invoke-virtual {v3}, Ljava/util/Vector;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_2

    invoke-direct {p0, v0}, Lcom/dchoc/idead/isometric/IsometricScene;->drawDeferredRecursive(Lcom/dchoc/idead/isometric/IsometricObject;)V

    goto :goto_2

    :cond_4
    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mLootRewards:Lcom/dchoc/idead/objects/LootRewardManager;

    iget-object v1, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mCamera:Lcom/dchoc/idead/isometric/Camera;

    invoke-virtual {v0, v1}, Lcom/dchoc/idead/objects/LootRewardManager;->doDraw(Lcom/dchoc/idead/isometric/Camera;)V

    move v1, v2

    :goto_3
    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mFeedbacks:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_5

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mFeedbacks:Ljava/util/Vector;

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/isometric/Feedback;

    iget-object v3, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mCamera:Lcom/dchoc/idead/isometric/Camera;

    invoke-virtual {v0, v3}, Lcom/dchoc/idead/isometric/Feedback;->doDraw(Lcom/dchoc/idead/isometric/Camera;)V

    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_3

    :cond_5
    :goto_4
    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mFloaters:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v2, v0, :cond_6

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mFloaters:Ljava/util/Vector;

    invoke-virtual {v0, v2}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/isometric/Floater;

    iget-object v1, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mCamera:Lcom/dchoc/idead/isometric/Camera;

    invoke-virtual {v0, v1}, Lcom/dchoc/idead/isometric/Floater;->doDraw(Lcom/dchoc/idead/isometric/Camera;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    :cond_6
    invoke-static {v6, v6}, Lcom/dchoc/opengl/OGL;->setScreenScale(FF)V

    return-void
.end method

.method public doPostDraw()V
    .locals 0

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    return-void
.end method

.method public drawBackground()V
    .locals 4

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v0

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    move-result v1

    iget-object v2, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mGradientBackground:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/SpriteObject;->getWidth()I

    move-result v2

    mul-int/lit8 v2, v2, 0x2

    mul-int/lit8 v3, v2, 0x2

    add-int/2addr v0, v3

    int-to-float v0, v0

    iget-object v3, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mGradientBackground:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/SpriteObject;->getWidth()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v0, v3

    int-to-float v1, v1

    iget-object v3, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mGradientBackground:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/SpriteObject;->getHeight()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v1, v3

    invoke-static {}, Lcom/dchoc/opengl/OGL;->pushParameters()Lcom/dchoc/opengl/OGLParameters;

    invoke-static {v0, v1}, Lcom/dchoc/opengl/OGL;->setScale(FF)V

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mGradientBackground:Lcom/dchoc/spriteobject/SpriteObject;

    neg-int v1, v2

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/spriteobject/SpriteObject;->draw(II)V

    invoke-static {}, Lcom/dchoc/opengl/OGL;->popParameters()V

    return-void
.end method

.method public drawGrid(Lcom/dchoc/idead/isometric/IsometricObject;)V
    .locals 8

    invoke-virtual {p1}, Lcom/dchoc/idead/isometric/IsometricObject;->getX()F

    move-result v1

    invoke-virtual {p1}, Lcom/dchoc/idead/isometric/IsometricObject;->getY()F

    move-result v2

    const/4 v0, 0x0

    :goto_0
    const/16 v3, 0xa

    if-gt v0, v3, :cond_0

    invoke-static {}, Lcom/dchoc/idead/isometric/IsometricTile;->getTileSize()F

    move-result v3

    int-to-float v4, v0

    mul-float/2addr v4, v3

    add-float/2addr v4, v1

    int-to-float v5, v0

    mul-float/2addr v5, v3

    add-float/2addr v5, v1

    const/high16 v6, 0x41200000    # 10.0f

    mul-float/2addr v3, v6

    add-float/2addr v3, v2

    invoke-static {v4, v2}, Lcom/dchoc/idead/Transform;->toScreenX(FF)F

    move-result v6

    invoke-static {v4, v2}, Lcom/dchoc/idead/Transform;->toScreenY(FF)F

    move-result v4

    invoke-static {v5, v3}, Lcom/dchoc/idead/Transform;->toScreenX(FF)F

    move-result v7

    invoke-static {v5, v3}, Lcom/dchoc/idead/Transform;->toScreenY(FF)F

    move-result v3

    const v5, 0xff00

    invoke-static {v5}, Lcom/dchoc/opengl/OGL;->setColorRGB(I)V

    iget-object v5, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mCamera:Lcom/dchoc/idead/isometric/Camera;

    invoke-virtual {v5}, Lcom/dchoc/idead/isometric/Camera;->getX()F

    move-result v5

    sub-float v5, v6, v5

    float-to-int v5, v5

    iget-object v6, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mCamera:Lcom/dchoc/idead/isometric/Camera;

    invoke-virtual {v6}, Lcom/dchoc/idead/isometric/Camera;->getY()F

    move-result v6

    sub-float/2addr v4, v6

    float-to-int v4, v4

    iget-object v6, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mCamera:Lcom/dchoc/idead/isometric/Camera;

    invoke-virtual {v6}, Lcom/dchoc/idead/isometric/Camera;->getX()F

    move-result v6

    sub-float v6, v7, v6

    float-to-int v6, v6

    iget-object v7, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mCamera:Lcom/dchoc/idead/isometric/Camera;

    invoke-virtual {v7}, Lcom/dchoc/idead/isometric/Camera;->getY()F

    move-result v7

    sub-float/2addr v3, v7

    float-to-int v3, v3

    invoke-static {v5, v4, v6, v3}, Lcom/dchoc/opengl/OGL;->drawLine(IIII)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public findObject(II)Lcom/dchoc/idead/isometric/IsometricObject;
    .locals 3

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mObjects:[Ljava/util/Vector;

    aget-object v0, v0, p1

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_1

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mObjects:[Ljava/util/Vector;

    aget-object v0, v0, p1

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/isometric/IsometricObject;

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricObject;->getID()I

    move-result v2

    if-ne v2, p2, :cond_0

    :goto_1
    return-object v0

    :cond_0
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    goto :goto_1
.end method

.method public getAlertedZombies()Ljava/util/Vector;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mAlertedZombies:Ljava/util/Vector;

    return-object v0
.end method

.method public getCamera()Lcom/dchoc/idead/isometric/Camera;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mCamera:Lcom/dchoc/idead/isometric/Camera;

    return-object v0
.end method

.method public getClosestObject(Ljava/util/Vector;Z)Lcom/dchoc/idead/isometric/IsometricObject;
    .locals 5

    invoke-virtual {p1}, Ljava/util/Vector;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v2, 0x0

    :cond_0
    return-object v2

    :cond_1
    invoke-virtual {p1}, Ljava/util/Vector;->firstElement()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/isometric/IsometricObject;

    const/4 v1, 0x1

    move-object v2, v0

    :goto_0
    invoke-virtual {p1}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_0

    invoke-virtual {p1, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/isometric/IsometricObject;

    if-eqz p2, :cond_3

    iget-object v3, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mPlayer:Lcom/dchoc/idead/characters/PlayerCharacter;

    if-ne v0, v3, :cond_3

    :cond_2
    :goto_1
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0

    :cond_3
    if-eqz p2, :cond_4

    iget-object v3, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mPlayer:Lcom/dchoc/idead/characters/PlayerCharacter;

    if-ne v2, v3, :cond_4

    move-object v2, v0

    goto :goto_1

    :cond_4
    invoke-virtual {v2}, Lcom/dchoc/idead/isometric/IsometricObject;->isDeferring()Z

    move-result v3

    if-eqz v3, :cond_5

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricObject;->getDeferringObject()Lcom/dchoc/idead/isometric/IsometricObject;

    move-result-object v3

    if-ne v3, v2, :cond_5

    move-object v2, v0

    goto :goto_1

    :cond_5
    invoke-virtual {v2}, Lcom/dchoc/idead/isometric/IsometricObject;->getY()F

    move-result v3

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricObject;->getY()F

    move-result v4

    cmpg-float v3, v3, v4

    if-ltz v3, :cond_6

    invoke-virtual {v2}, Lcom/dchoc/idead/isometric/IsometricObject;->getY()F

    move-result v3

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricObject;->getY()F

    move-result v4

    cmpl-float v3, v3, v4

    if-nez v3, :cond_7

    invoke-virtual {v2}, Lcom/dchoc/idead/isometric/IsometricObject;->getX()F

    move-result v3

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricObject;->getX()F

    move-result v4

    cmpl-float v3, v3, v4

    if-lez v3, :cond_7

    :cond_6
    move-object v2, v0

    goto :goto_1

    :cond_7
    invoke-virtual {v2}, Lcom/dchoc/idead/isometric/IsometricObject;->isHidden()Z

    move-result v3

    if-eqz v3, :cond_2

    move-object v2, v0

    goto :goto_1
.end method

.method public getClosestTileX(F)I
    .locals 2

    invoke-static {}, Lcom/dchoc/idead/isometric/IsometricTile;->getTileSize()F

    move-result v0

    div-float v0, p1, v0

    float-to-int v0, v0

    if-gez v0, :cond_1

    const/4 v0, 0x0

    :cond_0
    :goto_0
    return v0

    :cond_1
    iget v1, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mColumns:I

    if-lt v0, v1, :cond_0

    iget v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mColumns:I

    add-int/lit8 v0, v0, -0x1

    goto :goto_0
.end method

.method public getClosestTileY(F)I
    .locals 2

    invoke-static {}, Lcom/dchoc/idead/isometric/IsometricTile;->getTileSize()F

    move-result v0

    div-float v0, p1, v0

    float-to-int v0, v0

    if-gez v0, :cond_1

    const/4 v0, 0x0

    :cond_0
    :goto_0
    return v0

    :cond_1
    iget v1, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mRows:I

    if-lt v0, v1, :cond_0

    iget v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mRows:I

    add-int/lit8 v0, v0, -0x1

    goto :goto_0
.end method

.method public getColumns()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mColumns:I

    return v0
.end method

.method public getEditMoveTileAt(FF)Lcom/dchoc/idead/isometric/IsometricTile;
    .locals 3

    const/4 v0, 0x0

    const/4 v2, 0x0

    cmpg-float v1, v2, p1

    if-gtz v1, :cond_3

    iget v1, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mWidth:F

    cmpg-float v1, p1, v1

    if-gez v1, :cond_3

    cmpg-float v1, p2, v2

    if-gtz v1, :cond_1

    :cond_0
    :goto_0
    invoke-static {}, Lcom/dchoc/idead/isometric/IsometricTile;->getTileSize()F

    move-result v1

    div-float v1, p1, v1

    float-to-int v1, v1

    invoke-virtual {p0, v1, v0}, Lcom/dchoc/idead/isometric/IsometricScene;->getTile(II)Lcom/dchoc/idead/isometric/IsometricTile;

    move-result-object v0

    :goto_1
    return-object v0

    :cond_1
    iget v1, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mHeight:F

    cmpl-float v1, p2, v1

    if-ltz v1, :cond_2

    iget-object v1, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mTiles:[[Lcom/dchoc/idead/isometric/IsometricTile;

    aget-object v0, v1, v0

    array-length v0, v0

    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    :cond_2
    invoke-static {}, Lcom/dchoc/idead/isometric/IsometricTile;->getTileSize()F

    move-result v0

    div-float v0, p2, v0

    float-to-int v0, v0

    if-lez v0, :cond_0

    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    :cond_3
    const/4 v0, 0x0

    goto :goto_1
.end method

.method public getGameEngine()Lcom/dchoc/idead/GameEngine;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mGameEngine:Lcom/dchoc/idead/GameEngine;

    return-object v0
.end method

.method public getHeight()F
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mHeight:F

    return v0
.end method

.method public getHiddenID()S
    .locals 1

    iget-short v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mHiddenID:S

    return v0
.end method

.method public getInitialZoom()F
    .locals 1

    invoke-static {}, Lcom/dchoc/idead/tuner/Tuner;->getInitialZoom()F

    move-result v0

    return v0
.end method

.method public getLootRewards()Lcom/dchoc/idead/objects/LootRewardManager;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mLootRewards:Lcom/dchoc/idead/objects/LootRewardManager;

    return-object v0
.end method

.method public getNeighbor(Lcom/dchoc/idead/player/NeighborProfile;)Lcom/dchoc/idead/characters/NeighborCharacter;
    .locals 4

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mObjects:[Ljava/util/Vector;

    const/4 v1, 0x7

    aget-object v2, v0, v1

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    invoke-virtual {v2}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_1

    invoke-virtual {v2, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/characters/NeighborCharacter;

    invoke-virtual {v0}, Lcom/dchoc/idead/characters/NeighborCharacter;->getProfile()Lcom/dchoc/idead/player/NeighborProfile;

    move-result-object v3

    if-ne v3, p1, :cond_0

    :goto_1
    return-object v0

    :cond_0
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    goto :goto_1
.end method

.method public getNeighborCharacter()Lcom/dchoc/idead/characters/NeighborCharacter;
    .locals 7

    const/4 v3, 0x1

    const/4 v5, 0x0

    const/high16 v6, 0x42480000    # 50.0f

    const-string v1, "DEMO.AllJoynService"

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "IsometricScene$getNeighborCharacter (mCharacter == null) "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mCharacter:Lcom/dchoc/idead/characters/NeighborCharacter;

    if-nez v0, :cond_1

    move v0, v3

    :goto_0
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mCharacter:Lcom/dchoc/idead/characters/NeighborCharacter;

    if-nez v0, :cond_0

    new-instance v0, Lcom/dchoc/idead/player/NeighborProfile;

    const-string v1, "Neighbor"

    const-string v2, "ID"

    const/16 v4, 0x786

    invoke-direct/range {v0 .. v5}, Lcom/dchoc/idead/player/NeighborProfile;-><init>(Ljava/lang/String;Ljava/lang/String;IIZ)V

    iget-object v1, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mPlayer:Lcom/dchoc/idead/characters/PlayerCharacter;

    invoke-virtual {v1}, Lcom/dchoc/idead/characters/PlayerCharacter;->getAvatar()Lcom/dchoc/idead/player/AvatarDescription;

    move-result-object v1

    iget-object v2, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mPlayer:Lcom/dchoc/idead/characters/PlayerCharacter;

    invoke-virtual {v2}, Lcom/dchoc/idead/characters/PlayerCharacter;->getX()F

    move-result v2

    add-float/2addr v2, v6

    iget-object v3, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mPlayer:Lcom/dchoc/idead/characters/PlayerCharacter;

    invoke-virtual {v3}, Lcom/dchoc/idead/characters/PlayerCharacter;->getY()F

    move-result v3

    add-float/2addr v3, v6

    invoke-virtual {p0, v0, v1, v2, v3}, Lcom/dchoc/idead/isometric/IsometricScene;->createNeighbor(Lcom/dchoc/idead/player/NeighborProfile;Lcom/dchoc/idead/player/AvatarDescription;FF)Lcom/dchoc/idead/characters/NeighborCharacter;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mCharacter:Lcom/dchoc/idead/characters/NeighborCharacter;

    :cond_0
    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mCharacter:Lcom/dchoc/idead/characters/NeighborCharacter;

    return-object v0

    :cond_1
    move v0, v5

    goto :goto_0
.end method

.method public getObjectAt(FFZZ)Lcom/dchoc/idead/isometric/IsometricObject;
    .locals 8

    const/4 v3, 0x0

    const/4 v4, 0x1

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mObjectsTree:Lcom/dchoc/collection/Quadtree;

    invoke-virtual {v0, p1, p2}, Lcom/dchoc/collection/Quadtree;->query(FF)Ljava/util/Vector;

    move-result-object v5

    move v2, v3

    :goto_0
    invoke-virtual {v5}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v2, v0, :cond_3

    invoke-virtual {v5, v2}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/isometric/IsometricObject;

    if-nez p4, :cond_0

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricObject;->getType()I

    move-result v1

    packed-switch v1, :pswitch_data_0

    :cond_0
    :pswitch_0
    move v1, v3

    :goto_1
    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricObject;->getType()I

    move-result v6

    const/4 v7, 0x4

    if-ne v6, v7, :cond_1

    move-object v1, v0

    check-cast v1, Lcom/dchoc/idead/objects/DecorationObject;

    invoke-virtual {v1}, Lcom/dchoc/idead/objects/DecorationObject;->isHiddenByMission()Z

    move-result v1

    :cond_1
    if-nez v1, :cond_4

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricObject;->getCollision()Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v6

    if-eqz v6, :cond_4

    invoke-virtual {v6}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionPolygon()[F

    move-result-object v6

    if-eqz v6, :cond_4

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricObject;->getScreenX()F

    move-result v7

    sub-float v7, p1, v7

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricObject;->getScreenY()F

    move-result v0

    sub-float v0, p2, v0

    invoke-static {v7, v0, v6}, Lcom/dchoc/idead/isometric/IsometricUtils;->isInside(FF[F)Z

    move-result v0

    if-nez v0, :cond_4

    move v0, v4

    :goto_2
    if-eqz v0, :cond_2

    invoke-static {v2, v5}, Lcom/dchoc/idead/isometric/IsometricUtils;->fastRemove(ILjava/util/Vector;)V

    move v0, v2

    :goto_3
    move v2, v0

    goto :goto_0

    :pswitch_1
    move-object v1, v0

    check-cast v1, Lcom/dchoc/idead/characters/ZombieCharacter;

    invoke-virtual {v1}, Lcom/dchoc/idead/characters/ZombieCharacter;->isAlive()Z

    move-result v1

    if-nez v1, :cond_0

    move v1, v4

    goto :goto_1

    :pswitch_2
    move-object v1, v0

    check-cast v1, Lcom/dchoc/idead/objects/LootObject;

    invoke-virtual {v1}, Lcom/dchoc/idead/objects/LootObject;->isAlive()Z

    move-result v1

    if-nez v1, :cond_0

    move v1, v4

    goto :goto_1

    :pswitch_3
    move-object v1, v0

    check-cast v1, Lcom/dchoc/idead/objects/FenceObject;

    invoke-virtual {v1}, Lcom/dchoc/idead/objects/FenceObject;->isAlive()Z

    move-result v1

    if-nez v1, :cond_0

    move v1, v4

    goto :goto_1

    :cond_2
    add-int/lit8 v0, v2, 0x1

    goto :goto_3

    :cond_3
    invoke-virtual {p0, v5, p3}, Lcom/dchoc/idead/isometric/IsometricScene;->getClosestObject(Ljava/util/Vector;Z)Lcom/dchoc/idead/isometric/IsometricObject;

    move-result-object v0

    return-object v0

    :cond_4
    move v0, v1

    goto :goto_2

    nop

    :pswitch_data_0
    .packed-switch 0x2
        :pswitch_1
        :pswitch_2
        :pswitch_0
        :pswitch_3
    .end packed-switch
.end method

.method public getObjectRotation(Lcom/dchoc/idead/isometric/IsometricObject;)I
    .locals 1

    invoke-virtual {p0, p1}, Lcom/dchoc/idead/isometric/IsometricScene;->isObjectRotateable(Lcom/dchoc/idead/isometric/IsometricObject;)Z

    move-result v0

    if-eqz v0, :cond_0

    check-cast p1, Lcom/dchoc/idead/objects/DecorationObject;

    invoke-virtual {p1}, Lcom/dchoc/idead/objects/DecorationObject;->getRotation()I

    move-result v0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x1

    goto :goto_0
.end method

.method public getObjects(I)Ljava/util/Vector;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mObjects:[Ljava/util/Vector;

    aget-object v0, v0, p1

    return-object v0
.end method

.method public getObjects()[Ljava/util/Vector;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mObjects:[Ljava/util/Vector;

    return-object v0
.end method

.method public getObjectsAt(FFLjava/util/Vector;)V
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mObjectsTree:Lcom/dchoc/collection/Quadtree;

    invoke-virtual {v0, p1, p2, p3}, Lcom/dchoc/collection/Quadtree;->query(FFLjava/util/Vector;)V

    return-void
.end method

.method public getObjectsTree()Lcom/dchoc/collection/Quadtree;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mObjectsTree:Lcom/dchoc/collection/Quadtree;

    return-object v0
.end method

.method public getOutsideViewpointTimer()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mOutsideViewpointTimer:I

    return v0
.end method

.method public getPathfinder()Lcom/dchoc/idead/pathfinding/Pathfinder;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mPathfinder:Lcom/dchoc/idead/pathfinding/Pathfinder;

    return-object v0
.end method

.method public getPlayer()Lcom/dchoc/idead/characters/PlayerCharacter;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mPlayer:Lcom/dchoc/idead/characters/PlayerCharacter;

    return-object v0
.end method

.method public getPlayer(Lcom/dchoc/idead/player/AvatarDescription;)Lcom/dchoc/idead/characters/PlayerCharacter;
    .locals 5

    const/4 v2, 0x0

    const/4 v4, 0x1

    if-nez p1, :cond_1

    move-object v0, v2

    :cond_0
    :goto_0
    return-object v0

    :cond_1
    const/4 v0, 0x0

    move v1, v0

    :goto_1
    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mObjects:[Ljava/util/Vector;

    aget-object v0, v0, v4

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_2

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mObjects:[Ljava/util/Vector;

    aget-object v0, v0, v4

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/characters/PlayerCharacter;

    invoke-virtual {v0}, Lcom/dchoc/idead/characters/PlayerCharacter;->getAvatar()Lcom/dchoc/idead/player/AvatarDescription;

    move-result-object v3

    if-eq v3, p1, :cond_0

    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_1

    :cond_2
    move-object v0, v2

    goto :goto_0
.end method

.method public getRows()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mRows:I

    return v0
.end method

.method public getScale()F
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mScale:F

    return v0
.end method

.method public getSelectedObject()Lcom/dchoc/idead/isometric/IsometricObject;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mSelectedObject:Lcom/dchoc/idead/isometric/IsometricObject;

    return-object v0
.end method

.method public getState()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mState:I

    return v0
.end method

.method public getTile(II)Lcom/dchoc/idead/isometric/IsometricTile;
    .locals 1

    if-ltz p1, :cond_0

    iget v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mColumns:I

    if-ge p1, v0, :cond_0

    if-ltz p2, :cond_0

    iget v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mRows:I

    if-ge p2, v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mTiles:[[Lcom/dchoc/idead/isometric/IsometricTile;

    aget-object v0, v0, p1

    aget-object v0, v0, p2

    :goto_0
    return-object v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public getTileAt(FF)Lcom/dchoc/idead/isometric/IsometricTile;
    .locals 2

    const/4 v1, 0x0

    cmpg-float v0, v1, p1

    if-gtz v0, :cond_0

    iget v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mWidth:F

    cmpg-float v0, p1, v0

    if-gez v0, :cond_0

    cmpg-float v0, v1, p2

    if-gtz v0, :cond_0

    iget v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mHeight:F

    cmpg-float v0, p2, v0

    if-gez v0, :cond_0

    invoke-static {}, Lcom/dchoc/idead/isometric/IsometricTile;->getTileSize()F

    move-result v0

    div-float v0, p1, v0

    float-to-int v0, v0

    invoke-static {}, Lcom/dchoc/idead/isometric/IsometricTile;->getTileSize()F

    move-result v1

    div-float v1, p2, v1

    float-to-int v1, v1

    invoke-virtual {p0, v0, v1}, Lcom/dchoc/idead/isometric/IsometricScene;->getTile(II)Lcom/dchoc/idead/isometric/IsometricTile;

    move-result-object v0

    :goto_0
    return-object v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public getTileAtCenterOfScreen()Lcom/dchoc/idead/isometric/IsometricTile;
    .locals 5

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v0

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    move-result v1

    iget-object v2, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mCamera:Lcom/dchoc/idead/isometric/Camera;

    invoke-virtual {v2}, Lcom/dchoc/idead/isometric/Camera;->getX()F

    move-result v2

    shr-int/lit8 v0, v0, 0x1

    int-to-float v0, v0

    iget v3, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mScale:F

    div-float v3, v4, v3

    mul-float/2addr v0, v3

    add-float/2addr v0, v2

    iget-object v2, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mCamera:Lcom/dchoc/idead/isometric/Camera;

    invoke-virtual {v2}, Lcom/dchoc/idead/isometric/Camera;->getY()F

    move-result v2

    shr-int/lit8 v1, v1, 0x1

    int-to-float v1, v1

    iget v3, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mScale:F

    div-float v3, v4, v3

    mul-float/2addr v1, v3

    add-float/2addr v1, v2

    invoke-static {v0, v1}, Lcom/dchoc/idead/Transform;->toWorldX(FF)F

    move-result v2

    invoke-static {v0, v1}, Lcom/dchoc/idead/Transform;->toWorldY(FF)F

    move-result v0

    invoke-virtual {p0, v2}, Lcom/dchoc/idead/isometric/IsometricScene;->getClosestTileX(F)I

    move-result v1

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/isometric/IsometricScene;->getClosestTileY(F)I

    move-result v0

    invoke-virtual {p0, v1, v0}, Lcom/dchoc/idead/isometric/IsometricScene;->getTile(II)Lcom/dchoc/idead/isometric/IsometricTile;

    move-result-object v0

    return-object v0
.end method

.method public getTouchIdleTimer()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mTouchIdleTimer:I

    return v0
.end method

.method public getUpdateBreakableObjects()J
    .locals 2

    iget-wide v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mUpdateBreakbleObjects:J

    return-wide v0
.end method

.method public getWidth()F
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mWidth:F

    return v0
.end method

.method public init()V
    .locals 12

    const/16 v11, 0x8

    const/4 v3, 0x0

    const/4 v6, 0x0

    const/16 v8, 0x32

    const/high16 v10, 0x40000000    # 2.0f

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v2

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    move-result v4

    invoke-static {p0}, Lcom/dchoc/idead/isometric/IsometricUtils;->init(Lcom/dchoc/idead/isometric/IsometricScene;)V

    filled-new-array {v8, v8}, [I

    move-result-object v0

    const-class v1, Lcom/dchoc/idead/isometric/IsometricTile;

    invoke-static {v1, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[Lcom/dchoc/idead/isometric/IsometricTile;

    iput-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mTiles:[[Lcom/dchoc/idead/isometric/IsometricTile;

    move v1, v6

    :goto_0
    if-ge v1, v8, :cond_1

    move v0, v6

    :goto_1
    if-ge v0, v8, :cond_0

    iget-object v5, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mTiles:[[Lcom/dchoc/idead/isometric/IsometricTile;

    aget-object v5, v5, v0

    new-instance v7, Lcom/dchoc/idead/isometric/IsometricTile;

    invoke-direct {v7, v0, v1}, Lcom/dchoc/idead/isometric/IsometricTile;-><init>(BB)V

    aput-object v7, v5, v1

    add-int/lit8 v0, v0, 0x1

    int-to-byte v0, v0

    goto :goto_1

    :cond_0
    add-int/lit8 v0, v1, 0x1

    int-to-byte v0, v0

    move v1, v0

    goto :goto_0

    :cond_1
    iput v8, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mColumns:I

    iput v8, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mRows:I

    const/high16 v0, 0x42480000    # 50.0f

    invoke-static {}, Lcom/dchoc/idead/isometric/IsometricTile;->getTileSize()F

    move-result v1

    mul-float/2addr v0, v1

    iput v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mWidth:F

    const/high16 v0, 0x42480000    # 50.0f

    invoke-static {}, Lcom/dchoc/idead/isometric/IsometricTile;->getTileSize()F

    move-result v1

    mul-float/2addr v0, v1

    iput v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mHeight:F

    invoke-static {}, Lcom/dchoc/idead/tuner/Tuner;->getInitialZoom()F

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mScale:F

    new-instance v0, Lcom/dchoc/idead/isometric/IsometricFloor;

    invoke-direct {v0}, Lcom/dchoc/idead/isometric/IsometricFloor;-><init>()V

    iput-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mFloor:Lcom/dchoc/idead/isometric/IsometricFloor;

    new-instance v0, Lcom/dchoc/spriteobject/SpriteObject;

    const v1, 0x1012b

    invoke-direct {v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;-><init>(I)V

    iput-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mGradientBackground:Lcom/dchoc/spriteobject/SpriteObject;

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mGradientBackground:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/SpriteObject;->getCurrentAnimationData()Lcom/dchoc/spriteobject/Animation;

    move-result-object v0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Lcom/dchoc/spriteobject/Animation;->setCustomScaleValue(F)V

    new-instance v0, Lcom/dchoc/idead/isometric/Camera;

    int-to-float v1, v2

    int-to-float v2, v4

    invoke-direct {v0, v3, v3, v1, v2}, Lcom/dchoc/idead/isometric/Camera;-><init>(FFFF)V

    iput-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mCamera:Lcom/dchoc/idead/isometric/Camera;

    const/high16 v5, 0x42c80000    # 100.0f

    const/high16 v4, 0x43160000    # 150.0f

    const v2, -0x3c5d8000    # -325.0f

    const v1, 0x45061000    # 2145.0f

    const v0, 0x44924000    # 1170.0f

    invoke-static {}, Lcom/dchoc/iphonewrappers/DeviceWrapper;->useHDIngameGraphics()Z

    move-result v7

    if-eqz v7, :cond_2

    mul-float/2addr v5, v10

    mul-float/2addr v4, v10

    mul-float/2addr v3, v10

    mul-float/2addr v2, v10

    mul-float/2addr v1, v10

    mul-float/2addr v0, v10

    :cond_2
    const/4 v7, 0x1

    iput-short v7, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mHiddenID:S

    iget-object v7, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mCamera:Lcom/dchoc/idead/isometric/Camera;

    neg-float v8, v5

    sub-float v9, v2, v4

    mul-float/2addr v5, v10

    add-float/2addr v5, v1

    mul-float/2addr v4, v10

    add-float/2addr v4, v0

    invoke-virtual {v7, v8, v9, v5, v4}, Lcom/dchoc/idead/isometric/Camera;->setBounds(FFFF)V

    new-instance v4, Lcom/dchoc/idead/pathfinding/Pathfinder;

    invoke-direct {v4, p0}, Lcom/dchoc/idead/pathfinding/Pathfinder;-><init>(Lcom/dchoc/idead/isometric/IsometricScene;)V

    iput-object v4, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mPathfinder:Lcom/dchoc/idead/pathfinding/Pathfinder;

    new-instance v4, Lcom/dchoc/idead/objects/LootRewardManager;

    invoke-direct {v4, p0}, Lcom/dchoc/idead/objects/LootRewardManager;-><init>(Lcom/dchoc/idead/isometric/IsometricScene;)V

    iput-object v4, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mLootRewards:Lcom/dchoc/idead/objects/LootRewardManager;

    new-instance v4, Ljava/util/Vector;

    const/16 v5, 0x200

    invoke-direct {v4, v5}, Ljava/util/Vector;-><init>(I)V

    iput-object v4, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mObjectsPool:Ljava/util/Vector;

    new-array v4, v11, [Ljava/util/Vector;

    iput-object v4, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mObjects:[Ljava/util/Vector;

    move v4, v6

    :goto_2
    iget-object v5, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mObjects:[Ljava/util/Vector;

    array-length v5, v5

    if-ge v4, v5, :cond_3

    iget-object v5, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mObjects:[Ljava/util/Vector;

    new-instance v7, Ljava/util/Vector;

    const/16 v8, 0x30

    invoke-direct {v7, v8}, Ljava/util/Vector;-><init>(I)V

    aput-object v7, v5, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    :cond_3
    new-instance v4, Ljava/util/Vector;

    const/16 v5, 0x18

    invoke-direct {v4, v5}, Ljava/util/Vector;-><init>(I)V

    iput-object v4, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mAlertedObjects:Ljava/util/Vector;

    new-instance v4, Ljava/util/Vector;

    const/16 v5, 0x18

    invoke-direct {v4, v5}, Ljava/util/Vector;-><init>(I)V

    iput-object v4, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mAlertedZombies:Ljava/util/Vector;

    new-instance v4, Ljava/util/Vector;

    invoke-direct {v4, v11}, Ljava/util/Vector;-><init>(I)V

    iput-object v4, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mFloaters:Ljava/util/Vector;

    new-instance v4, Ljava/util/Vector;

    invoke-direct {v4, v11}, Ljava/util/Vector;-><init>(I)V

    iput-object v4, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mFeedbacks:Ljava/util/Vector;

    new-instance v4, Lcom/dchoc/collection/Quadtree;

    invoke-direct {v4, v3, v2, v1, v0}, Lcom/dchoc/collection/Quadtree;-><init>(FFFF)V

    iput-object v4, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mObjectsTree:Lcom/dchoc/collection/Quadtree;

    new-instance v0, Ljava/util/Vector;

    const/16 v1, 0x100

    invoke-direct {v0, v1}, Ljava/util/Vector;-><init>(I)V

    iput-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mObjectsQuery:Ljava/util/Vector;

    new-instance v0, Ljava/util/Vector;

    const/16 v1, 0x100

    invoke-direct {v0, v1}, Ljava/util/Vector;-><init>(I)V

    iput-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mDeferredObjects:Ljava/util/Vector;

    new-instance v0, Lcom/dchoc/math/Vec2;

    invoke-direct {v0}, Lcom/dchoc/math/Vec2;-><init>()V

    iput-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mSelectedObjectDelta:Lcom/dchoc/math/Vec2;

    iput v6, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mState:I

    invoke-static {}, Lcom/dchoc/idead/Timing;->getTimestamp()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mUpdateBreakbleObjects:J

    iput-boolean v6, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mSelectedObjectAtValidPosition:Z

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mSelectedObjectTile:Lcom/dchoc/idead/isometric/IsometricTile;

    const v0, 0x7fffffff

    iput v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mGestureX:I

    const v0, 0x7fffffff

    iput v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mGestureY:I

    invoke-static {}, Lcom/dchoc/idead/tuner/Tuner;->getInitialZoom()F

    move-result v0

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/isometric/IsometricScene;->setScale(F)V

    sget-object v0, Lcom/dchoc/idead/isometric/IsometricScene;->smRedGlow:Lcom/dchoc/spriteobject/SpriteObject;

    if-nez v0, :cond_4

    const v0, 0x13c3f

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    sput-object v0, Lcom/dchoc/idead/isometric/IsometricScene;->smRedGlow:Lcom/dchoc/spriteobject/SpriteObject;

    :cond_4
    sget-object v0, Lcom/dchoc/idead/isometric/IsometricScene;->smGreenGlow:Lcom/dchoc/spriteobject/SpriteObject;

    if-nez v0, :cond_5

    const v0, 0x13c11

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    sput-object v0, Lcom/dchoc/idead/isometric/IsometricScene;->smGreenGlow:Lcom/dchoc/spriteobject/SpriteObject;

    :cond_5
    return-void
.end method

.method public isAZL237Present()Z
    .locals 8

    const/4 v3, 0x5

    const/4 v2, 0x4

    const/4 v7, 0x3

    const/4 v4, 0x1

    const/4 v1, 0x0

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mObjects:[Ljava/util/Vector;

    aget-object v0, v0, v4

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mObjects:[Ljava/util/Vector;

    aget-object v0, v0, v4

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    :goto_0
    if-nez v0, :cond_1

    move v1, v4

    :cond_0
    :goto_1
    return v1

    :cond_1
    const/16 v6, 0x64

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mObjects:[Ljava/util/Vector;

    aget-object v0, v0, v2

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mObjects:[Ljava/util/Vector;

    aget-object v0, v0, v2

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    :goto_2
    iget-object v2, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mObjects:[Ljava/util/Vector;

    aget-object v2, v2, v3

    if-eqz v2, :cond_4

    iget-object v2, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mObjects:[Ljava/util/Vector;

    aget-object v2, v2, v3

    invoke-virtual {v2}, Ljava/util/Vector;->size()I

    move-result v2

    :goto_3
    iget-object v3, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mObjects:[Ljava/util/Vector;

    const/4 v5, 0x6

    aget-object v3, v3, v5

    if-eqz v3, :cond_3

    iget-object v3, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mObjects:[Ljava/util/Vector;

    const/4 v5, 0x6

    aget-object v3, v3, v5

    invoke-virtual {v3}, Ljava/util/Vector;->size()I

    move-result v3

    :goto_4
    iget-object v5, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mObjects:[Ljava/util/Vector;

    aget-object v5, v5, v7

    if-eqz v5, :cond_2

    iget-object v5, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mObjects:[Ljava/util/Vector;

    aget-object v5, v5, v7

    invoke-virtual {v5}, Ljava/util/Vector;->size()I

    move-result v5

    :goto_5
    if-nez v0, :cond_0

    if-nez v2, :cond_0

    if-nez v3, :cond_0

    if-gt v5, v6, :cond_0

    move v1, v4

    goto :goto_1

    :cond_2
    move v5, v1

    goto :goto_5

    :cond_3
    move v3, v1

    goto :goto_4

    :cond_4
    move v2, v1

    goto :goto_3

    :cond_5
    move v0, v1

    goto :goto_2

    :cond_6
    move v0, v1

    goto :goto_0
.end method

.method public isObjectRotateable(Lcom/dchoc/idead/isometric/IsometricObject;)Z
    .locals 2

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lcom/dchoc/idead/isometric/IsometricObject;->getType()I

    move-result v0

    const/4 v1, 0x4

    if-ne v0, v1, :cond_0

    check-cast p1, Lcom/dchoc/idead/objects/DecorationObject;

    invoke-virtual {p1}, Lcom/dchoc/idead/objects/DecorationObject;->isRotateable()Z

    move-result v0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isSelectedObjectAtValidPosition()Z
    .locals 1

    iget-boolean v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mSelectedObjectAtValidPosition:Z

    return v0
.end method

.method public logicUpdate(I)I
    .locals 6

    const/4 v5, 0x1

    const/4 v2, 0x0

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mCamera:Lcom/dchoc/idead/isometric/Camera;

    invoke-virtual {v0, p1}, Lcom/dchoc/idead/isometric/Camera;->logicUpdate(I)I

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mFloor:Lcom/dchoc/idead/isometric/IsometricFloor;

    invoke-virtual {v0, p1}, Lcom/dchoc/idead/isometric/IsometricFloor;->logicUpdate(I)I

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mLootRewards:Lcom/dchoc/idead/objects/LootRewardManager;

    invoke-virtual {v0, p1}, Lcom/dchoc/idead/objects/LootRewardManager;->logicUpdate(I)I

    iget v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mState:I

    if-nez v0, :cond_3

    move v1, v2

    :goto_0
    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mObjects:[Ljava/util/Vector;

    array-length v0, v0

    if-ge v1, v0, :cond_2

    move v3, v2

    :goto_1
    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mObjects:[Ljava/util/Vector;

    aget-object v0, v0, v1

    invoke-virtual {v0}, Ljava/util/Vector;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mObjects:[Ljava/util/Vector;

    aget-object v0, v0, v1

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v3, v0, :cond_1

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mObjects:[Ljava/util/Vector;

    aget-object v0, v0, v1

    invoke-virtual {v0, v3}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/isometric/IsometricObject;

    invoke-virtual {v0, p1}, Lcom/dchoc/idead/isometric/IsometricObject;->logicUpdate(I)I

    move-result v4

    if-ne v4, v5, :cond_0

    iget-object v4, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mObjects:[Ljava/util/Vector;

    aget-object v4, v4, v1

    invoke-static {v3, v4}, Lcom/dchoc/toolkit/ToolkitHelpers;->fastRemove(ILjava/util/Vector;)V

    invoke-virtual {p0, v0, v2}, Lcom/dchoc/idead/isometric/IsometricScene;->removeObject(Lcom/dchoc/idead/isometric/IsometricObject;Z)V

    move v0, v3

    :goto_2
    move v3, v0

    goto :goto_1

    :cond_0
    add-int/lit8 v0, v3, 0x1

    goto :goto_2

    :cond_1
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0

    :cond_2
    invoke-direct {p0}, Lcom/dchoc/idead/isometric/IsometricScene;->updateBreakableObjects()V

    :cond_3
    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mSelectedObject:Lcom/dchoc/idead/isometric/IsometricObject;

    if-eqz v0, :cond_5

    invoke-static {}, Lcom/dchoc/hud/HUD;->getState()I

    move-result v0

    const/4 v1, 0x5

    if-eq v0, v1, :cond_4

    invoke-static {}, Lcom/dchoc/hud/HUD;->getState()I

    move-result v0

    const/4 v1, 0x7

    if-ne v0, v1, :cond_5

    :cond_4
    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mSelectedObject:Lcom/dchoc/idead/isometric/IsometricObject;

    invoke-virtual {v0, v5}, Lcom/dchoc/idead/isometric/IsometricObject;->setHighlighted(Z)V

    :cond_5
    move v1, v2

    :goto_3
    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mFeedbacks:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_6

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mFeedbacks:Ljava/util/Vector;

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/isometric/Feedback;

    invoke-virtual {v0, p1}, Lcom/dchoc/idead/isometric/Feedback;->logicUpdate(I)I

    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_3

    :cond_6
    move v1, v2

    :goto_4
    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mFloaters:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_7

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mFloaters:Ljava/util/Vector;

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/isometric/Floater;

    invoke-virtual {v0, p1}, Lcom/dchoc/idead/isometric/Floater;->logicUpdate(I)I

    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_4

    :cond_7
    iget-boolean v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mUpdateDeferredTiles:Z

    if-eqz v0, :cond_8

    invoke-virtual {p0}, Lcom/dchoc/idead/isometric/IsometricScene;->updateDeferredTiles()V

    iput-boolean v2, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mUpdateDeferredTiles:Z

    :cond_8
    iget-boolean v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mUpdateFences:Z

    if-eqz v0, :cond_9

    invoke-direct {p0}, Lcom/dchoc/idead/isometric/IsometricScene;->updateFences()V

    iput-boolean v2, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mUpdateFences:Z

    :cond_9
    iget-boolean v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mUpdateNeighbors:Z

    if-eqz v0, :cond_a

    invoke-static {}, Lcom/dchoc/idead/tutorial/TutorialFlow;->isCompleted()Z

    move-result v0

    if-eqz v0, :cond_a

    invoke-virtual {p0}, Lcom/dchoc/idead/isometric/IsometricScene;->updateNeighbors()V

    iput-boolean v2, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mUpdateNeighbors:Z

    :cond_a
    iget-boolean v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mUpdateAlertedObjects:Z

    if-eqz v0, :cond_b

    invoke-virtual {p0}, Lcom/dchoc/idead/isometric/IsometricScene;->updateAlertedObjects()V

    iput-boolean v2, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mUpdateAlertedObjects:Z

    :cond_b
    iget-boolean v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mUpdateHiddenObjects:Z

    if-eqz v0, :cond_c

    invoke-virtual {p0}, Lcom/dchoc/idead/isometric/IsometricScene;->updateHiddenObjects()V

    iput-boolean v2, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mUpdateHiddenObjects:Z

    :cond_c
    iget v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mTouchIdleTimer:I

    if-ltz v0, :cond_d

    iget v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mTouchIdleTimer:I

    add-int/2addr v0, p1

    iput v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mTouchIdleTimer:I

    :cond_d
    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mPlayer:Lcom/dchoc/idead/characters/PlayerCharacter;

    if-eqz v0, :cond_f

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mPlayer:Lcom/dchoc/idead/characters/PlayerCharacter;

    invoke-virtual {v0}, Lcom/dchoc/idead/characters/PlayerCharacter;->getDrawId()S

    move-result v0

    iget-short v1, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mDrawID:S

    if-ne v0, v1, :cond_f

    iput v2, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mOutsideViewpointTimer:I

    :goto_5
    iget v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mState:I

    if-nez v0, :cond_11

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mCamera:Lcom/dchoc/idead/isometric/Camera;

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/Camera;->isFreeScroll()Z

    move-result v0

    if-eqz v0, :cond_11

    invoke-static {}, Lcom/dchoc/idead/tutorial/TutorialFlow;->isCenterCameraActive()Z

    move-result v0

    if-eqz v0, :cond_11

    invoke-static {}, Lcom/dchoc/idead/GameEngine;->getInstance()Lcom/dchoc/idead/GameEngine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/GameEngine;->getState()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_e

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mPlayer:Lcom/dchoc/idead/characters/PlayerCharacter;

    if-nez v0, :cond_10

    :cond_e
    :goto_6
    return v2

    :cond_f
    iget v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mOutsideViewpointTimer:I

    add-int/2addr v0, p1

    iput v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mOutsideViewpointTimer:I

    goto :goto_5

    :cond_10
    const/16 v0, 0xaad

    const/16 v1, 0x50

    invoke-static {v0, v1, v5}, Lcom/dchoc/idead/missions/MissionManager;->updateCounter(III)V

    :cond_11
    sget-object v0, Lcom/dchoc/idead/isometric/IsometricScene;->smGreenGlow:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, p1}, Lcom/dchoc/spriteobject/SpriteObject;->logicUpdate(I)V

    sget-object v0, Lcom/dchoc/idead/isometric/IsometricScene;->smRedGlow:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, p1}, Lcom/dchoc/spriteobject/SpriteObject;->logicUpdate(I)V

    invoke-static {}, Lcom/dchoc/idead/tutorial/TutorialFlow;->isCompleted()Z

    move-result v0

    if-eqz v0, :cond_e

    sget-boolean v0, Lcom/dchoc/idead/isometric/IsometricScene;->mRecreateZombies:Z

    if-eqz v0, :cond_e

    sget-boolean v0, Lcom/dchoc/idead/GameEngine;->loading:Z

    if-nez v0, :cond_e

    invoke-virtual {p0}, Lcom/dchoc/idead/isometric/IsometricScene;->recreateZombieItems()V

    sput-boolean v2, Lcom/dchoc/idead/isometric/IsometricScene;->mRecreateZombies:Z

    goto :goto_6
.end method

.method public processTouchEvent(Lcom/dchoc/idead/touch/TouchEvent;)V
    .locals 10

    const/4 v9, 0x7

    const/4 v8, 0x2

    const/high16 v7, 0x3f800000    # 1.0f

    const/4 v3, 0x0

    const/4 v2, 0x1

    invoke-static {}, Lcom/dchoc/hud/WindowManager;->isNPCDialogOpeningOrClosing()Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mLootRewards:Lcom/dchoc/idead/objects/LootRewardManager;

    invoke-virtual {v0, p1}, Lcom/dchoc/idead/objects/LootRewardManager;->processToucEvent(Lcom/dchoc/idead/touch/TouchEvent;)V

    invoke-virtual {p1}, Lcom/dchoc/idead/touch/TouchEvent;->isConsumed()Z

    move-result v0

    if-nez v0, :cond_0

    sget-boolean v0, Lcom/dchoc/idead/isometric/IsometricScene;->FORCE_GESTURE_EVENT:Z

    if-eqz v0, :cond_2

    sput-boolean v3, Lcom/dchoc/idead/isometric/IsometricScene;->FORCE_GESTURE_EVENT:Z

    const/4 v0, 0x4

    invoke-virtual {p1, v0}, Lcom/dchoc/idead/touch/TouchEvent;->setType(I)V

    :cond_2
    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mCamera:Lcom/dchoc/idead/isometric/Camera;

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/Camera;->getX()F

    move-result v0

    invoke-virtual {p1}, Lcom/dchoc/idead/touch/TouchEvent;->getX()I

    move-result v1

    int-to-float v1, v1

    iget v4, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mScale:F

    div-float v4, v7, v4

    mul-float/2addr v1, v4

    add-float v5, v0, v1

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mCamera:Lcom/dchoc/idead/isometric/Camera;

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/Camera;->getY()F

    move-result v0

    invoke-virtual {p1}, Lcom/dchoc/idead/touch/TouchEvent;->getY()I

    move-result v1

    int-to-float v1, v1

    iget v4, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mScale:F

    div-float v4, v7, v4

    mul-float/2addr v1, v4

    add-float v6, v0, v1

    invoke-virtual {p1}, Lcom/dchoc/idead/touch/TouchEvent;->getType()I

    move-result v0

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    const/4 v0, -0x1

    iput v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mTouchIdleTimer:I

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mCamera:Lcom/dchoc/idead/isometric/Camera;

    invoke-virtual {v0, v3}, Lcom/dchoc/idead/isometric/Camera;->setFreeScroll(Z)V

    iget v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mState:I

    if-ne v0, v8, :cond_3

    invoke-virtual {p0, v5, v6, v2, v2}, Lcom/dchoc/idead/isometric/IsometricScene;->getObjectAt(FFZZ)Lcom/dchoc/idead/isometric/IsometricObject;

    move-result-object v0

    iget-object v1, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mSelectedObject:Lcom/dchoc/idead/isometric/IsometricObject;

    if-ne v0, v1, :cond_0

    iput-boolean v2, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mSelectedObjectPressed:Z

    invoke-static {v5, v6}, Lcom/dchoc/idead/Transform;->toWorldX(FF)F

    move-result v0

    invoke-static {v5, v6}, Lcom/dchoc/idead/Transform;->toWorldY(FF)F

    move-result v1

    iget-object v2, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mSelectedObjectDelta:Lcom/dchoc/math/Vec2;

    iget-object v3, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mSelectedObjectTile:Lcom/dchoc/idead/isometric/IsometricTile;

    invoke-virtual {v3}, Lcom/dchoc/idead/isometric/IsometricTile;->getX()F

    move-result v3

    sub-float/2addr v0, v3

    iget-object v3, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mSelectedObjectTile:Lcom/dchoc/idead/isometric/IsometricTile;

    invoke-virtual {v3}, Lcom/dchoc/idead/isometric/IsometricTile;->getY()F

    move-result v3

    sub-float/2addr v1, v3

    invoke-virtual {v2, v0, v1}, Lcom/dchoc/math/Vec2;->set(FF)V

    goto :goto_0

    :cond_3
    iget v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mState:I

    if-nez v0, :cond_0

    invoke-virtual {p0, v5, v6, v2, v2}, Lcom/dchoc/idead/isometric/IsometricScene;->getObjectAt(FFZZ)Lcom/dchoc/idead/isometric/IsometricObject;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mHighlightObject:Lcom/dchoc/idead/isometric/IsometricObject;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricObject;->isFloor()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {v0, p1}, Lcom/dchoc/idead/isometric/IsometricObject;->touchEventOccured(Lcom/dchoc/idead/touch/TouchEvent;)V

    goto/16 :goto_0

    :pswitch_1
    iput v3, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mTouchIdleTimer:I

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mCamera:Lcom/dchoc/idead/isometric/Camera;

    invoke-virtual {v0, v2}, Lcom/dchoc/idead/isometric/Camera;->setFreeScroll(Z)V

    const v0, 0x7fffffff

    iput v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mGestureX:I

    const v0, 0x7fffffff

    iput v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mGestureY:I

    iput-boolean v3, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mSelectedObjectPressed:Z

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mHighlightObject:Lcom/dchoc/idead/isometric/IsometricObject;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mHighlightObject:Lcom/dchoc/idead/isometric/IsometricObject;

    invoke-virtual {v0, p1}, Lcom/dchoc/idead/isometric/IsometricObject;->touchEventOccured(Lcom/dchoc/idead/touch/TouchEvent;)V

    goto/16 :goto_0

    :pswitch_2
    invoke-static {}, Ljavax/microedition/lcdui/DCSurfaceView;->disableDrag()Z

    move-result v0

    if-nez v0, :cond_0

    iget v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mState:I

    if-ne v0, v8, :cond_4

    iget-boolean v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mSelectedObjectPressed:Z

    if-eqz v0, :cond_4

    invoke-static {v5, v6}, Lcom/dchoc/idead/Transform;->toWorldX(FF)F

    move-result v0

    invoke-static {v5, v6}, Lcom/dchoc/idead/Transform;->toWorldY(FF)F

    move-result v1

    iget-object v2, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mSelectedObjectDelta:Lcom/dchoc/math/Vec2;

    invoke-virtual {v2}, Lcom/dchoc/math/Vec2;->getX()F

    move-result v2

    sub-float/2addr v0, v2

    iget-object v2, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mSelectedObjectDelta:Lcom/dchoc/math/Vec2;

    invoke-virtual {v2}, Lcom/dchoc/math/Vec2;->getY()F

    move-result v2

    sub-float/2addr v1, v2

    invoke-virtual {p0, v0, v1}, Lcom/dchoc/idead/isometric/IsometricScene;->getTileAt(FF)Lcom/dchoc/idead/isometric/IsometricTile;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mSelectedObjectTile:Lcom/dchoc/idead/isometric/IsometricTile;

    if-eq v0, v1, :cond_0

    iget-object v1, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mSelectedObject:Lcom/dchoc/idead/isometric/IsometricObject;

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricTile;->getX()F

    move-result v2

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricTile;->getY()F

    move-result v3

    invoke-virtual {v1, v2, v3}, Lcom/dchoc/idead/isometric/IsometricObject;->setPosition(FF)V

    iput-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mSelectedObjectTile:Lcom/dchoc/idead/isometric/IsometricTile;

    invoke-virtual {p0}, Lcom/dchoc/idead/isometric/IsometricScene;->checkSelectedObjectAtValidPosition()V

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mCamera:Lcom/dchoc/idead/isometric/Camera;

    iget-object v1, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mSelectedObject:Lcom/dchoc/idead/isometric/IsometricObject;

    invoke-virtual {v0, v1}, Lcom/dchoc/idead/isometric/Camera;->flyTo(Lcom/dchoc/idead/isometric/IsometricObject;)V

    goto/16 :goto_0

    :cond_4
    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mHighlightObject:Lcom/dchoc/idead/isometric/IsometricObject;

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mHighlightObject:Lcom/dchoc/idead/isometric/IsometricObject;

    invoke-virtual {v0, p1}, Lcom/dchoc/idead/isometric/IsometricObject;->touchEventOccured(Lcom/dchoc/idead/touch/TouchEvent;)V

    :cond_5
    invoke-virtual {p1}, Lcom/dchoc/idead/touch/TouchEvent;->getDeltaX()I

    move-result v0

    neg-int v0, v0

    int-to-float v0, v0

    iget v1, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mScale:F

    div-float v1, v7, v1

    mul-float/2addr v0, v1

    invoke-virtual {p1}, Lcom/dchoc/idead/touch/TouchEvent;->getDeltaY()I

    move-result v1

    neg-int v1, v1

    int-to-float v1, v1

    iget v2, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mScale:F

    div-float v2, v7, v2

    mul-float/2addr v1, v2

    invoke-static {}, Lcom/dchoc/idead/tutorial/TutorialFlow;->isCompleted()Z

    move-result v2

    if-eqz v2, :cond_0

    iget-object v2, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mCamera:Lcom/dchoc/idead/isometric/Camera;

    invoke-virtual {v2, v0, v1}, Lcom/dchoc/idead/isometric/Camera;->move(FF)V

    goto/16 :goto_0

    :pswitch_3
    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mHighlightObject:Lcom/dchoc/idead/isometric/IsometricObject;

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mHighlightObject:Lcom/dchoc/idead/isometric/IsometricObject;

    invoke-virtual {v0, p1}, Lcom/dchoc/idead/isometric/IsometricObject;->touchEventOccured(Lcom/dchoc/idead/touch/TouchEvent;)V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mHighlightObject:Lcom/dchoc/idead/isometric/IsometricObject;

    :cond_6
    invoke-virtual {p1}, Lcom/dchoc/idead/touch/TouchEvent;->getX()I

    move-result v0

    invoke-virtual {p1}, Lcom/dchoc/idead/touch/TouchEvent;->getInitialX()I

    move-result v1

    sub-int/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    invoke-virtual {p1}, Lcom/dchoc/idead/touch/TouchEvent;->getY()I

    move-result v1

    invoke-virtual {p1}, Lcom/dchoc/idead/touch/TouchEvent;->getInitialY()I

    move-result v2

    sub-int/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v1

    invoke-static {}, Lcom/dchoc/idead/tutorial/TutorialFlow;->isCompleted()Z

    move-result v2

    if-eqz v2, :cond_7

    iget v2, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mGestureX:I

    const v3, 0x7fffffff

    if-eq v2, v3, :cond_7

    iget v2, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mGestureY:I

    const v3, 0x7fffffff

    if-eq v2, v3, :cond_7

    sget v2, Ljavax/microedition/lcdui/DCSurfaceView;->scaleDelta:I

    invoke-virtual {p0, v2}, Lcom/dchoc/idead/isometric/IsometricScene;->updateScale(I)V

    :cond_7
    iput v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mGestureX:I

    iput v1, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mGestureY:I

    goto/16 :goto_0

    :pswitch_4
    iget v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mState:I

    if-ne v0, v8, :cond_9

    invoke-static {v5, v6}, Lcom/dchoc/idead/Transform;->toWorldX(FF)F

    move-result v0

    invoke-static {v5, v6}, Lcom/dchoc/idead/Transform;->toWorldY(FF)F

    move-result v1

    invoke-virtual {p0, v0, v1}, Lcom/dchoc/idead/isometric/IsometricScene;->getEditMoveTileAt(FF)Lcom/dchoc/idead/isometric/IsometricTile;

    move-result-object v1

    if-eqz v1, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mSelectedObjectTile:Lcom/dchoc/idead/isometric/IsometricTile;

    if-eq v1, v0, :cond_0

    invoke-virtual {v1}, Lcom/dchoc/idead/isometric/IsometricTile;->getX()F

    move-result v0

    invoke-virtual {v1}, Lcom/dchoc/idead/isometric/IsometricTile;->getY()F

    move-result v3

    iget-object v4, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mSelectedObject:Lcom/dchoc/idead/isometric/IsometricObject;

    invoke-virtual {v4}, Lcom/dchoc/idead/isometric/IsometricObject;->getItem()Lcom/dchoc/idead/items/Item;

    move-result-object v4

    iget-object v5, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mSelectedObject:Lcom/dchoc/idead/isometric/IsometricObject;

    invoke-static {v0, v3, v4, v5}, Lcom/dchoc/idead/isometric/IsometricUtils;->isPositionValidAt(FFLcom/dchoc/idead/items/Item;Lcom/dchoc/idead/isometric/IsometricObject;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mSelectedObjectAtValidPosition:Z

    iget-object v3, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mSelectedObject:Lcom/dchoc/idead/isometric/IsometricObject;

    iget-boolean v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mSelectedObjectAtValidPosition:Z

    if-eqz v0, :cond_8

    const v0, -0x449f00a0

    :goto_1
    invoke-virtual {v3, v2, v0}, Lcom/dchoc/idead/isometric/IsometricObject;->setHighlighted(ZI)V

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mSelectedObject:Lcom/dchoc/idead/isometric/IsometricObject;

    invoke-virtual {v1}, Lcom/dchoc/idead/isometric/IsometricTile;->getX()F

    move-result v2

    invoke-virtual {v1}, Lcom/dchoc/idead/isometric/IsometricTile;->getY()F

    move-result v3

    invoke-virtual {v0, v2, v3}, Lcom/dchoc/idead/isometric/IsometricObject;->setPosition(FF)V

    iput-object v1, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mSelectedObjectTile:Lcom/dchoc/idead/isometric/IsometricTile;

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mCamera:Lcom/dchoc/idead/isometric/Camera;

    iget-object v1, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mSelectedObject:Lcom/dchoc/idead/isometric/IsometricObject;

    invoke-virtual {v0, v1}, Lcom/dchoc/idead/isometric/Camera;->flyTo(Lcom/dchoc/idead/isometric/IsometricObject;)V

    goto/16 :goto_0

    :cond_8
    const v0, -0x44009fa0

    goto :goto_1

    :cond_9
    iget v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mState:I

    if-ne v0, v2, :cond_d

    invoke-virtual {p0, v5, v6, v2, v2}, Lcom/dchoc/idead/isometric/IsometricScene;->getObjectAt(FFZZ)Lcom/dchoc/idead/isometric/IsometricObject;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-static {}, Lcom/dchoc/hud/HUD;->getState()I

    move-result v0

    if-ne v0, v9, :cond_b

    invoke-virtual {v1}, Lcom/dchoc/idead/isometric/IsometricObject;->getType()I

    move-result v0

    const/4 v4, 0x4

    if-eq v0, v4, :cond_a

    invoke-virtual {v1}, Lcom/dchoc/idead/isometric/IsometricObject;->getType()I

    move-result v0

    if-eqz v0, :cond_a

    invoke-virtual {v1}, Lcom/dchoc/idead/isometric/IsometricObject;->getType()I

    move-result v0

    if-eq v0, v2, :cond_a

    invoke-virtual {v1}, Lcom/dchoc/idead/isometric/IsometricObject;->getType()I

    move-result v0

    if-eq v0, v9, :cond_a

    move v0, v2

    :goto_2
    if-eqz v0, :cond_0

    invoke-virtual {p0, v1}, Lcom/dchoc/idead/isometric/IsometricScene;->setSelectedObject(Lcom/dchoc/idead/isometric/IsometricObject;)V

    iput-boolean v2, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mSelectedObjectAtValidPosition:Z

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mSelectedObject:Lcom/dchoc/idead/isometric/IsometricObject;

    const v3, -0x449f00a0

    invoke-virtual {v0, v2, v3}, Lcom/dchoc/idead/isometric/IsometricObject;->setHighlighted(ZI)V

    invoke-virtual {p0, v1}, Lcom/dchoc/idead/isometric/IsometricScene;->centerToObject(Lcom/dchoc/idead/isometric/IsometricObject;)V

    invoke-static {}, Lcom/dchoc/hud/HUD;->getState()I

    move-result v0

    if-eq v0, v9, :cond_0

    const/16 v0, 0x8

    invoke-static {v0}, Lcom/dchoc/hud/HUD;->changeState(I)V

    goto/16 :goto_0

    :cond_a
    move v0, v3

    goto :goto_2

    :cond_b
    invoke-virtual {v1}, Lcom/dchoc/idead/isometric/IsometricObject;->getType()I

    move-result v0

    if-eq v0, v8, :cond_c

    invoke-virtual {v1}, Lcom/dchoc/idead/isometric/IsometricObject;->getType()I

    move-result v0

    const/4 v4, 0x3

    if-eq v0, v4, :cond_c

    invoke-virtual {v1}, Lcom/dchoc/idead/isometric/IsometricObject;->getType()I

    move-result v0

    if-eq v0, v2, :cond_c

    invoke-virtual {v1}, Lcom/dchoc/idead/isometric/IsometricObject;->getType()I

    move-result v0

    if-eq v0, v9, :cond_c

    move v3, v2

    :cond_c
    move v0, v3

    goto :goto_2

    :cond_d
    iget v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mState:I

    if-nez v0, :cond_0

    invoke-virtual {p0, v5, v6, v2, v2}, Lcom/dchoc/idead/isometric/IsometricScene;->getObjectAt(FFZZ)Lcom/dchoc/idead/isometric/IsometricObject;

    move-result-object v1

    if-eqz v1, :cond_12

    invoke-virtual {v1}, Lcom/dchoc/idead/isometric/IsometricObject;->isFloor()Z

    move-result v0

    if-nez v0, :cond_12

    invoke-virtual {v1}, Lcom/dchoc/idead/isometric/IsometricObject;->isHidden()Z

    move-result v0

    if-nez v0, :cond_f

    :cond_e
    :goto_3
    if-eqz v1, :cond_11

    if-nez v3, :cond_11

    invoke-virtual {v1, p1}, Lcom/dchoc/idead/isometric/IsometricObject;->touchEventOccured(Lcom/dchoc/idead/touch/TouchEvent;)V

    invoke-virtual {v1}, Lcom/dchoc/idead/isometric/IsometricObject;->getType()I

    move-result v0

    if-ne v0, v2, :cond_0

    invoke-static {}, Lcom/dchoc/idead/tutorial/TutorialFlow;->isCompleted()Z

    move-result v0

    if-eqz v0, :cond_0

    move-object v0, v1

    check-cast v0, Lcom/dchoc/idead/characters/PlayerCharacter;

    invoke-virtual {v0}, Lcom/dchoc/idead/characters/PlayerCharacter;->getAvatar()Lcom/dchoc/idead/player/AvatarDescription;

    move-result-object v0

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getActiveAvatar()Lcom/dchoc/idead/player/AvatarDescription;

    move-result-object v1

    if-eq v1, v0, :cond_0

    invoke-virtual {v0}, Lcom/dchoc/idead/player/AvatarDescription;->getCharacter()I

    move-result v0

    invoke-static {v0}, Lcom/dchoc/idead/player/PlayerProfile;->setActiveAvatar(I)V

    goto/16 :goto_0

    :cond_f
    invoke-static {v5, v6}, Lcom/dchoc/idead/Transform;->toWorldX(FF)F

    move-result v0

    invoke-static {v5, v6}, Lcom/dchoc/idead/Transform;->toWorldY(FF)F

    move-result v4

    invoke-virtual {p0, v0, v4}, Lcom/dchoc/idead/isometric/IsometricScene;->getTileAt(FF)Lcom/dchoc/idead/isometric/IsometricTile;

    move-result-object v0

    if-eqz v0, :cond_e

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricTile;->getObjects()Ljava/util/Vector;

    move-result-object v7

    move v4, v3

    :goto_4
    invoke-virtual {v7}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v4, v0, :cond_12

    invoke-virtual {v7, v4}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/isometric/IsometricObject;

    if-eqz v0, :cond_10

    if-eq v1, v0, :cond_e

    :cond_10
    add-int/lit8 v0, v4, 0x1

    move v4, v0

    goto :goto_4

    :cond_11
    if-eqz v3, :cond_0

    invoke-static {v5, v6}, Lcom/dchoc/idead/Transform;->toWorld(FF)Lcom/dchoc/math/Vec2;

    move-result-object v0

    iget-object v1, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mPlayer:Lcom/dchoc/idead/characters/PlayerCharacter;

    invoke-virtual {v0}, Lcom/dchoc/math/Vec2;->getX()F

    move-result v2

    invoke-virtual {v0}, Lcom/dchoc/math/Vec2;->getY()F

    move-result v0

    invoke-virtual {v1, v2, v0}, Lcom/dchoc/idead/characters/PlayerCharacter;->addMoveAction(FF)Z

    invoke-virtual {p0, v5, v6}, Lcom/dchoc/idead/isometric/IsometricScene;->addFeedback(FF)V

    goto/16 :goto_0

    :pswitch_5
    iget v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mState:I

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mHighlightObject:Lcom/dchoc/idead/isometric/IsometricObject;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mHighlightObject:Lcom/dchoc/idead/isometric/IsometricObject;

    invoke-virtual {v0, p1}, Lcom/dchoc/idead/isometric/IsometricObject;->touchEventOccured(Lcom/dchoc/idead/touch/TouchEvent;)V

    goto/16 :goto_0

    :cond_12
    move v3, v2

    goto :goto_3

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_2
        :pswitch_1
        :pswitch_4
        :pswitch_3
        :pswitch_5
    .end packed-switch
.end method

.method public recreateZombieItems()V
    .locals 3

    const v0, 0x1492f

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->getResourceByteArray(I)Lcom/dchoc/toolkit/DChocByteArray;

    move-result-object v0

    :goto_0
    :try_start_0
    new-instance v1, Lcom/dchoc/idead/items/ZombieItem;

    invoke-direct {v1, v0}, Lcom/dchoc/idead/items/ZombieItem;-><init>(Lcom/dchoc/toolkit/DChocByteArray;)V

    invoke-virtual {v1}, Lcom/dchoc/idead/items/ZombieItem;->getID()I

    move-result v2

    sparse-switch v2, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    sput-object v1, Lcom/dchoc/idead/isometric/IsometricScene;->zombieItemBossWeak:Lcom/dchoc/idead/items/ZombieItem;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    const v0, 0x14930

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->getResourceByteArray(I)Lcom/dchoc/toolkit/DChocByteArray;

    move-result-object v0

    :goto_1
    :try_start_1
    new-instance v1, Lcom/dchoc/idead/items/DestructibleItem;

    invoke-direct {v1, v0}, Lcom/dchoc/idead/items/DestructibleItem;-><init>(Lcom/dchoc/toolkit/DChocByteArray;)V

    invoke-virtual {v1}, Lcom/dchoc/idead/items/DestructibleItem;->getSubType()I

    move-result v2

    packed-switch v2, :pswitch_data_0

    goto :goto_1

    :pswitch_0
    sput-object v1, Lcom/dchoc/idead/isometric/IsometricScene;->itemPaper:Lcom/dchoc/idead/items/DestructibleItem;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception v0

    const v0, 0x14931

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->getResourceByteArray(I)Lcom/dchoc/toolkit/DChocByteArray;

    move-result-object v0

    :goto_2
    :try_start_2
    new-instance v1, Lcom/dchoc/idead/items/CollectibleItem;

    invoke-direct {v1, v0}, Lcom/dchoc/idead/items/CollectibleItem;-><init>(Lcom/dchoc/toolkit/DChocByteArray;)V

    invoke-virtual {v1}, Lcom/dchoc/idead/items/CollectibleItem;->getID()I

    move-result v2

    packed-switch v2, :pswitch_data_1

    goto :goto_2

    :pswitch_1
    sput-object v1, Lcom/dchoc/idead/isometric/IsometricScene;->itemRedCard:Lcom/dchoc/idead/items/CollectibleItem;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_2

    :catch_2
    move-exception v0

    return-void

    :sswitch_1
    :try_start_3
    sput-object v1, Lcom/dchoc/idead/isometric/IsometricScene;->zombieItemPineMart:Lcom/dchoc/idead/items/ZombieItem;

    goto :goto_0

    :sswitch_2
    sput-object v1, Lcom/dchoc/idead/isometric/IsometricScene;->zombieItemSalesman:Lcom/dchoc/idead/items/ZombieItem;

    goto :goto_0

    :sswitch_3
    sput-object v1, Lcom/dchoc/idead/isometric/IsometricScene;->zombieItemJanitor:Lcom/dchoc/idead/items/ZombieItem;

    goto :goto_0

    :sswitch_4
    sput-object v1, Lcom/dchoc/idead/isometric/IsometricScene;->zombieItemGas:Lcom/dchoc/idead/items/ZombieItem;

    goto :goto_0

    :sswitch_5
    sput-object v1, Lcom/dchoc/idead/isometric/IsometricScene;->zombieItemWaitress:Lcom/dchoc/idead/items/ZombieItem;

    goto :goto_0

    :sswitch_6
    sput-object v1, Lcom/dchoc/idead/isometric/IsometricScene;->zombieItemPlumber:Lcom/dchoc/idead/items/ZombieItem;

    goto :goto_0

    :sswitch_7
    sput-object v1, Lcom/dchoc/idead/isometric/IsometricScene;->zombieItemFarmer:Lcom/dchoc/idead/items/ZombieItem;

    goto :goto_0

    :sswitch_8
    sput-object v1, Lcom/dchoc/idead/isometric/IsometricScene;->zombieItemFirefighter:Lcom/dchoc/idead/items/ZombieItem;

    goto :goto_0

    :sswitch_9
    sput-object v1, Lcom/dchoc/idead/isometric/IsometricScene;->zombieItemConstruction:Lcom/dchoc/idead/items/ZombieItem;

    goto :goto_0

    :sswitch_a
    sput-object v1, Lcom/dchoc/idead/isometric/IsometricScene;->zombieItemBossVendor:Lcom/dchoc/idead/items/ZombieItem;

    goto :goto_0

    :sswitch_b
    sput-object v1, Lcom/dchoc/idead/isometric/IsometricScene;->zombieItemBossHillBilly:Lcom/dchoc/idead/items/ZombieItem;

    goto :goto_0

    :sswitch_c
    sput-object v1, Lcom/dchoc/idead/isometric/IsometricScene;->zombieItemMilitary:Lcom/dchoc/idead/items/ZombieItem;
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    goto :goto_0

    :pswitch_2
    :try_start_4
    sput-object v1, Lcom/dchoc/idead/isometric/IsometricScene;->itemGreenCard:Lcom/dchoc/idead/items/CollectibleItem;

    goto :goto_2

    :pswitch_3
    sput-object v1, Lcom/dchoc/idead/isometric/IsometricScene;->itemBlueCard:Lcom/dchoc/idead/items/CollectibleItem;

    goto :goto_2

    :pswitch_4
    sput-object v1, Lcom/dchoc/idead/isometric/IsometricScene;->itemDropper:Lcom/dchoc/idead/items/CollectibleItem;

    goto :goto_2

    :pswitch_5
    sput-object v1, Lcom/dchoc/idead/isometric/IsometricScene;->itemTestTube:Lcom/dchoc/idead/items/CollectibleItem;

    goto :goto_2

    :pswitch_6
    sput-object v1, Lcom/dchoc/idead/isometric/IsometricScene;->itemPetriDish:Lcom/dchoc/idead/items/CollectibleItem;
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_2

    goto :goto_2

    :sswitch_data_0
    .sparse-switch
        0x38 -> :sswitch_0
        0x324 -> :sswitch_1
        0x750 -> :sswitch_5
        0x753 -> :sswitch_3
        0x75a -> :sswitch_2
        0x75e -> :sswitch_8
        0x760 -> :sswitch_9
        0x762 -> :sswitch_7
        0x764 -> :sswitch_4
        0x767 -> :sswitch_6
        0xbc3 -> :sswitch_a
        0xc23 -> :sswitch_b
        0xc96 -> :sswitch_c
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x7c9
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0xc97
        :pswitch_1
        :pswitch_2
        :pswitch_3
        :pswitch_4
        :pswitch_6
        :pswitch_5
    .end packed-switch
.end method

.method public removeAllObjects()V
    .locals 5

    const/16 v4, 0x32

    const/4 v2, 0x0

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mPlayer:Lcom/dchoc/idead/characters/PlayerCharacter;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mPlayer:Lcom/dchoc/idead/characters/PlayerCharacter;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/dchoc/idead/characters/PlayerCharacter;->cancelActions(Z)V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mPlayer:Lcom/dchoc/idead/characters/PlayerCharacter;

    :cond_0
    move v1, v2

    :goto_0
    if-ge v1, v4, :cond_2

    move v0, v2

    :goto_1
    if-ge v0, v4, :cond_1

    iget-object v3, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mTiles:[[Lcom/dchoc/idead/isometric/IsometricTile;

    aget-object v3, v3, v0

    aget-object v3, v3, v1

    invoke-virtual {v3}, Lcom/dchoc/idead/isometric/IsometricTile;->removeAllObjects()V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_1
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0

    :cond_2
    move v1, v2

    :goto_2
    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mObjects:[Ljava/util/Vector;

    array-length v0, v0

    if-ge v1, v0, :cond_4

    move v3, v2

    :goto_3
    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mObjects:[Ljava/util/Vector;

    aget-object v0, v0, v1

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v3, v0, :cond_3

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mObjects:[Ljava/util/Vector;

    aget-object v0, v0, v1

    invoke-virtual {v0, v3}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/isometric/IsometricObject;

    invoke-direct {p0, v0}, Lcom/dchoc/idead/isometric/IsometricScene;->poolObject(Lcom/dchoc/idead/isometric/IsometricObject;)V

    add-int/lit8 v0, v3, 0x1

    move v3, v0

    goto :goto_3

    :cond_3
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_2

    :cond_4
    :goto_4
    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mObjects:[Ljava/util/Vector;

    array-length v0, v0

    if-ge v2, v0, :cond_5

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mObjects:[Ljava/util/Vector;

    aget-object v0, v0, v2

    invoke-virtual {v0}, Ljava/util/Vector;->removeAllElements()V

    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    :cond_5
    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mObjectsTree:Lcom/dchoc/collection/Quadtree;

    invoke-virtual {v0}, Lcom/dchoc/collection/Quadtree;->removeAll()V

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mAlertedObjects:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->removeAllElements()V

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mAlertedZombies:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->removeAllElements()V

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mFeedbacks:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->removeAllElements()V

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mFloaters:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->removeAllElements()V

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mLootRewards:Lcom/dchoc/idead/objects/LootRewardManager;

    invoke-virtual {v0}, Lcom/dchoc/idead/objects/LootRewardManager;->clearRewards()V

    invoke-static {}, Lcom/dchoc/hud/HUD;->getInGame()Lcom/dchoc/hud/HUDGame;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDGame;->removeAcceptHelps()V

    invoke-virtual {p0}, Lcom/dchoc/idead/isometric/IsometricScene;->setUpdateDeferredTiles()V

    invoke-virtual {p0}, Lcom/dchoc/idead/isometric/IsometricScene;->setUpdateFences()V

    invoke-virtual {p0}, Lcom/dchoc/idead/isometric/IsometricScene;->setUpdateAlertedObjects()V

    return-void
.end method

.method public removeObject(Lcom/dchoc/idead/isometric/IsometricObject;Z)V
    .locals 2

    if-nez p1, :cond_0

    :goto_0
    return-void

    :cond_0
    invoke-virtual {p1}, Lcom/dchoc/idead/isometric/IsometricObject;->remove()V

    invoke-virtual {p1}, Lcom/dchoc/idead/isometric/IsometricObject;->isDeferring()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/dchoc/idead/isometric/IsometricScene;->setUpdateDeferredTiles()V

    :cond_1
    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mObjectsTree:Lcom/dchoc/collection/Quadtree;

    invoke-virtual {v0, p1}, Lcom/dchoc/collection/Quadtree;->remove(Lcom/dchoc/collection/QuadtreeObject;)V

    if-eqz p2, :cond_2

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mObjects:[Ljava/util/Vector;

    invoke-virtual {p1}, Lcom/dchoc/idead/isometric/IsometricObject;->getType()I

    move-result v1

    aget-object v0, v0, v1

    invoke-virtual {v0, p1}, Ljava/util/Vector;->removeElement(Ljava/lang/Object;)Z

    :cond_2
    invoke-direct {p0, p1}, Lcom/dchoc/idead/isometric/IsometricScene;->poolObject(Lcom/dchoc/idead/isometric/IsometricObject;)V

    goto :goto_0
.end method

.method public rotateObject(Lcom/dchoc/idead/isometric/IsometricObject;)V
    .locals 1

    invoke-virtual {p0, p1}, Lcom/dchoc/idead/isometric/IsometricScene;->isObjectRotateable(Lcom/dchoc/idead/isometric/IsometricObject;)Z

    move-result v0

    if-eqz v0, :cond_0

    check-cast p1, Lcom/dchoc/idead/objects/DecorationObject;

    invoke-virtual {p1}, Lcom/dchoc/idead/objects/DecorationObject;->getRotation()I

    move-result v0

    if-nez v0, :cond_1

    const/4 v0, 0x1

    :goto_0
    invoke-virtual {p1, v0}, Lcom/dchoc/idead/objects/DecorationObject;->setRotation(I)V

    :cond_0
    return-void

    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public setNeighborCharacter(Lcom/dchoc/idead/characters/NeighborCharacter;I)V
    .locals 0

    iput-object p1, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mCharacter:Lcom/dchoc/idead/characters/NeighborCharacter;

    return-void
.end method

.method public setObjectRotation(Lcom/dchoc/idead/isometric/IsometricObject;I)V
    .locals 1

    invoke-virtual {p0, p1}, Lcom/dchoc/idead/isometric/IsometricScene;->isObjectRotateable(Lcom/dchoc/idead/isometric/IsometricObject;)Z

    move-result v0

    if-eqz v0, :cond_0

    check-cast p1, Lcom/dchoc/idead/objects/DecorationObject;

    invoke-virtual {p1, p2}, Lcom/dchoc/idead/objects/DecorationObject;->setRotation(I)V

    :cond_0
    return-void
.end method

.method public setPlayer(Lcom/dchoc/idead/characters/PlayerCharacter;)V
    .locals 0

    iput-object p1, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mPlayer:Lcom/dchoc/idead/characters/PlayerCharacter;

    return-void
.end method

.method public setScale(F)V
    .locals 7

    const/high16 v6, 0x40000000    # 2.0f

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v2

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    move-result v3

    invoke-static {}, Lcom/dchoc/idead/tuner/Tuner;->getMinZoom()F

    move-result v0

    invoke-static {}, Lcom/dchoc/idead/tuner/Tuner;->getMaxZoom()F

    move-result v1

    cmpg-float v4, p1, v0

    if-gez v4, :cond_1

    move p1, v0

    :cond_0
    :goto_0
    int-to-float v0, v2

    div-float v1, v5, p1

    mul-float/2addr v0, v1

    int-to-float v1, v3

    div-float v2, v5, p1

    mul-float/2addr v1, v2

    iget-object v2, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mCamera:Lcom/dchoc/idead/isometric/Camera;

    invoke-virtual {v2}, Lcom/dchoc/idead/isometric/Camera;->getX()F

    move-result v2

    iget-object v3, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mCamera:Lcom/dchoc/idead/isometric/Camera;

    invoke-virtual {v3}, Lcom/dchoc/idead/isometric/Camera;->getWidth()F

    move-result v3

    sub-float v3, v0, v3

    div-float/2addr v3, v6

    sub-float/2addr v2, v3

    iget-object v3, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mCamera:Lcom/dchoc/idead/isometric/Camera;

    invoke-virtual {v3}, Lcom/dchoc/idead/isometric/Camera;->getY()F

    move-result v3

    iget-object v4, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mCamera:Lcom/dchoc/idead/isometric/Camera;

    invoke-virtual {v4}, Lcom/dchoc/idead/isometric/Camera;->getHeight()F

    move-result v4

    sub-float v4, v1, v4

    div-float/2addr v4, v6

    sub-float/2addr v3, v4

    iget-object v4, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mCamera:Lcom/dchoc/idead/isometric/Camera;

    invoke-virtual {v4, v2, v3, v0, v1}, Lcom/dchoc/idead/isometric/Camera;->set(FFFF)V

    iput p1, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mScale:F

    return-void

    :cond_1
    cmpl-float v0, p1, v1

    if-lez v0, :cond_0

    move p1, v1

    goto :goto_0
.end method

.method public setSelectedObject(Lcom/dchoc/idead/isometric/IsometricObject;)V
    .locals 2

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mSelectedObject:Lcom/dchoc/idead/isometric/IsometricObject;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mSelectedObject:Lcom/dchoc/idead/isometric/IsometricObject;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/dchoc/idead/isometric/IsometricObject;->setHighlighted(Z)V

    :cond_0
    iput-object p1, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mSelectedObject:Lcom/dchoc/idead/isometric/IsometricObject;

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mSelectedObject:Lcom/dchoc/idead/isometric/IsometricObject;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mSelectedObject:Lcom/dchoc/idead/isometric/IsometricObject;

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricObject;->getTile()Lcom/dchoc/idead/isometric/IsometricTile;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mSelectedObjectTile:Lcom/dchoc/idead/isometric/IsometricTile;

    :cond_1
    return-void
.end method

.method public setUpdateAlertedObjects()V
    .locals 1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mUpdateAlertedObjects:Z

    return-void
.end method

.method public setUpdateBreakableObjects(J)V
    .locals 0

    iput-wide p1, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mUpdateBreakbleObjects:J

    return-void
.end method

.method public setUpdateDeferredTiles()V
    .locals 1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mUpdateDeferredTiles:Z

    return-void
.end method

.method public setUpdateFences()V
    .locals 1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mUpdateFences:Z

    return-void
.end method

.method public setUpdateHiddenObjects()V
    .locals 1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mUpdateHiddenObjects:Z

    return-void
.end method

.method public setUpdateNeighbors()V
    .locals 1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mUpdateNeighbors:Z

    return-void
.end method

.method public spawnBossVendorZombie()Z
    .locals 5

    const/4 v3, 0x2

    const/4 v2, 0x0

    invoke-static {}, Lcom/dchoc/idead/tutorial/TutorialFlow;->isCompleted()Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0xbc2

    invoke-static {v0}, Lcom/dchoc/idead/missions/MissionManager;->getMission(I)Lcom/dchoc/idead/missions/Mission;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/missions/Mission;->isCompleted()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {v0}, Lcom/dchoc/idead/missions/Mission;->getState()I

    move-result v0

    if-ne v0, v3, :cond_1

    :cond_0
    invoke-virtual {p0, v3}, Lcom/dchoc/idead/isometric/IsometricScene;->getObjects(I)Ljava/util/Vector;

    move-result-object v3

    move v1, v2

    :goto_0
    invoke-virtual {v3}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_3

    invoke-virtual {v3, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/characters/ZombieCharacter;

    invoke-virtual {v0}, Lcom/dchoc/idead/characters/ZombieCharacter;->getItem()Lcom/dchoc/idead/items/Item;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/items/ZombieItem;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/ZombieItem;->getID()I

    move-result v0

    const/16 v4, 0xbc3

    if-ne v0, v4, :cond_2

    :cond_1
    :goto_1
    return v2

    :cond_2
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0

    :cond_3
    const/4 v2, 0x1

    goto :goto_1
.end method

.method public spawnBossWeakZombie()Z
    .locals 5

    const/4 v3, 0x2

    const/4 v2, 0x0

    invoke-static {}, Lcom/dchoc/idead/tutorial/TutorialFlow;->isCompleted()Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x906

    invoke-static {v0}, Lcom/dchoc/idead/missions/MissionManager;->getMission(I)Lcom/dchoc/idead/missions/Mission;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/missions/Mission;->isCompleted()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {v0}, Lcom/dchoc/idead/missions/Mission;->getState()I

    move-result v0

    if-ne v0, v3, :cond_1

    :cond_0
    invoke-virtual {p0, v3}, Lcom/dchoc/idead/isometric/IsometricScene;->getObjects(I)Ljava/util/Vector;

    move-result-object v3

    move v1, v2

    :goto_0
    invoke-virtual {v3}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_3

    invoke-virtual {v3, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/characters/ZombieCharacter;

    invoke-virtual {v0}, Lcom/dchoc/idead/characters/ZombieCharacter;->getItem()Lcom/dchoc/idead/items/Item;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/items/ZombieItem;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/ZombieItem;->getID()I

    move-result v0

    const/16 v4, 0x38

    if-ne v0, v4, :cond_2

    :cond_1
    :goto_1
    return v2

    :cond_2
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0

    :cond_3
    const/4 v2, 0x1

    goto :goto_1
.end method

.method public spawnHillBillyZombie()Z
    .locals 5

    const/4 v3, 0x2

    const/4 v2, 0x0

    invoke-static {}, Lcom/dchoc/idead/tutorial/TutorialFlow;->isCompleted()Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0xc2a

    invoke-static {v0}, Lcom/dchoc/idead/missions/MissionManager;->getMission(I)Lcom/dchoc/idead/missions/Mission;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/missions/Mission;->isCompleted()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {v0}, Lcom/dchoc/idead/missions/Mission;->getState()I

    move-result v0

    if-ne v0, v3, :cond_1

    :cond_0
    invoke-virtual {p0, v3}, Lcom/dchoc/idead/isometric/IsometricScene;->getObjects(I)Ljava/util/Vector;

    move-result-object v3

    move v1, v2

    :goto_0
    invoke-virtual {v3}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_3

    invoke-virtual {v3, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/characters/ZombieCharacter;

    invoke-virtual {v0}, Lcom/dchoc/idead/characters/ZombieCharacter;->getItem()Lcom/dchoc/idead/items/Item;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/items/ZombieItem;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/ZombieItem;->getID()I

    move-result v0

    const/16 v4, 0xc23

    if-ne v0, v4, :cond_2

    :cond_1
    :goto_1
    return v2

    :cond_2
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0

    :cond_3
    const/4 v2, 0x1

    goto :goto_1
.end method

.method public spawnMilitaryZombie()Z
    .locals 5

    const/4 v3, 0x2

    const/4 v2, 0x0

    invoke-static {}, Lcom/dchoc/idead/tutorial/TutorialFlow;->isCompleted()Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0xc9d

    invoke-static {v0}, Lcom/dchoc/idead/missions/MissionManager;->getMission(I)Lcom/dchoc/idead/missions/Mission;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/missions/Mission;->isCompleted()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {v0}, Lcom/dchoc/idead/missions/Mission;->getState()I

    move-result v0

    if-ne v0, v3, :cond_1

    :cond_0
    invoke-virtual {p0, v3}, Lcom/dchoc/idead/isometric/IsometricScene;->getObjects(I)Ljava/util/Vector;

    move-result-object v3

    move v1, v2

    :goto_0
    invoke-virtual {v3}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_3

    invoke-virtual {v3, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/characters/ZombieCharacter;

    invoke-virtual {v0}, Lcom/dchoc/idead/characters/ZombieCharacter;->getItem()Lcom/dchoc/idead/items/Item;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/items/ZombieItem;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/ZombieItem;->getID()I

    move-result v0

    const/16 v4, 0xc96

    if-ne v0, v4, :cond_2

    :cond_1
    :goto_1
    return v2

    :cond_2
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0

    :cond_3
    const/4 v2, 0x1

    goto :goto_1
.end method

.method public spawnPages()Z
    .locals 5

    const/4 v2, 0x0

    invoke-static {}, Lcom/dchoc/idead/tutorial/TutorialFlow;->isCompleted()Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x8f7

    invoke-static {v0}, Lcom/dchoc/idead/missions/MissionManager;->getMission(I)Lcom/dchoc/idead/missions/Mission;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/missions/Mission;->isCompleted()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {v0}, Lcom/dchoc/idead/missions/Mission;->getState()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_1

    :cond_0
    const/4 v0, 0x3

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/isometric/IsometricScene;->getObjects(I)Ljava/util/Vector;

    move-result-object v3

    move v1, v2

    :goto_0
    invoke-virtual {v3}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_3

    :try_start_0
    invoke-virtual {v3, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/items/DestructibleItem;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/DestructibleItem;->getSubType()I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-result v0

    const/16 v4, 0x7c9

    if-ne v0, v4, :cond_2

    :cond_1
    :goto_1
    return v2

    :cond_2
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0

    :cond_3
    const/4 v2, 0x1

    goto :goto_1

    :catch_0
    move-exception v0

    goto :goto_1
.end method

.method public updateAccessibleTiles()V
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mPathfinder:Lcom/dchoc/idead/pathfinding/Pathfinder;

    invoke-virtual {v0}, Lcom/dchoc/idead/pathfinding/Pathfinder;->updateAccessibleNodes()V

    return-void
.end method

.method public updateAlertedObjects()V
    .locals 11

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mAlertedObjects:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mAlertedObjects:Ljava/util/Vector;

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/isometric/IsometricObject;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Lcom/dchoc/idead/isometric/IsometricObject;->setAlerted(Z)V

    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mAlertedObjects:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->removeAllElements()V

    const/4 v0, 0x0

    move v1, v0

    :goto_1
    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mAlertedZombies:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_6

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mAlertedZombies:Ljava/util/Vector;

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/characters/ZombieCharacter;

    invoke-virtual {v0}, Lcom/dchoc/idead/characters/ZombieCharacter;->getTile()Lcom/dchoc/idead/isometric/IsometricTile;

    move-result-object v2

    invoke-virtual {v0}, Lcom/dchoc/idead/characters/ZombieCharacter;->isAlive()Z

    move-result v3

    if-eqz v3, :cond_5

    invoke-virtual {v0}, Lcom/dchoc/idead/characters/ZombieCharacter;->isAlerted()Z

    move-result v0

    if-eqz v0, :cond_5

    if-eqz v2, :cond_5

    invoke-virtual {v2}, Lcom/dchoc/idead/isometric/IsometricTile;->getColumn()I

    move-result v5

    invoke-virtual {v2}, Lcom/dchoc/idead/isometric/IsometricTile;->getRow()I

    move-result v6

    const/4 v0, -0x4

    move v4, v0

    :goto_2
    const/4 v0, 0x4

    if-ge v4, v0, :cond_4

    const/4 v0, -0x4

    move v3, v0

    :goto_3
    const/4 v0, 0x4

    if-ge v3, v0, :cond_3

    add-int v0, v5, v4

    add-int v2, v6, v3

    invoke-virtual {p0, v0, v2}, Lcom/dchoc/idead/isometric/IsometricScene;->getTile(II)Lcom/dchoc/idead/isometric/IsometricTile;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricTile;->getObjects()Ljava/util/Vector;

    move-result-object v7

    const/4 v0, 0x0

    move v2, v0

    :goto_4
    invoke-virtual {v7}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v2, v0, :cond_2

    invoke-virtual {v7, v2}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/isometric/IsometricObject;

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricObject;->getType()I

    move-result v8

    const/4 v9, 0x2

    if-eq v8, v9, :cond_1

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricObject;->getType()I

    move-result v8

    const/4 v9, 0x1

    if-eq v8, v9, :cond_1

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricObject;->getType()I

    move-result v8

    const/4 v9, 0x7

    if-eq v8, v9, :cond_1

    const/4 v8, 0x1

    invoke-virtual {v0, v8}, Lcom/dchoc/idead/isometric/IsometricObject;->setAlerted(Z)V

    iget-object v8, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mAlertedObjects:Ljava/util/Vector;

    invoke-virtual {v8, v0}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    :cond_1
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_4

    :cond_2
    add-int/lit8 v0, v3, 0x1

    move v3, v0

    goto :goto_3

    :cond_3
    add-int/lit8 v0, v4, 0x1

    move v4, v0

    goto :goto_2

    :cond_4
    add-int/lit8 v0, v1, 0x1

    :goto_5
    move v1, v0

    goto :goto_1

    :cond_5
    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mAlertedZombies:Ljava/util/Vector;

    invoke-static {v1, v0}, Lcom/dchoc/toolkit/ToolkitHelpers;->fastRemove(ILjava/util/Vector;)V

    move v0, v1

    goto :goto_5

    :cond_6
    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mObjects:[Ljava/util/Vector;

    const/4 v1, 0x2

    aget-object v5, v0, v1

    const/4 v0, 0x0

    move v1, v0

    :goto_6
    invoke-virtual {v5}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_b

    invoke-virtual {v5, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/characters/ZombieCharacter;

    invoke-virtual {v0}, Lcom/dchoc/idead/characters/ZombieCharacter;->isAlerted()Z

    move-result v2

    if-eqz v2, :cond_a

    invoke-virtual {v0}, Lcom/dchoc/idead/characters/ZombieCharacter;->isAlive()Z

    move-result v2

    if-eqz v2, :cond_a

    invoke-virtual {v0}, Lcom/dchoc/idead/characters/ZombieCharacter;->getTile()Lcom/dchoc/idead/isometric/IsometricTile;

    move-result-object v2

    if-eqz v2, :cond_a

    invoke-virtual {v0}, Lcom/dchoc/idead/characters/ZombieCharacter;->getTile()Lcom/dchoc/idead/isometric/IsometricTile;

    move-result-object v2

    invoke-virtual {v2}, Lcom/dchoc/idead/isometric/IsometricTile;->getColumn()I

    move-result v6

    invoke-virtual {v0}, Lcom/dchoc/idead/characters/ZombieCharacter;->getTile()Lcom/dchoc/idead/isometric/IsometricTile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricTile;->getRow()I

    move-result v7

    const/4 v0, -0x4

    move v4, v0

    :goto_7
    const/4 v0, 0x4

    if-ge v4, v0, :cond_a

    const/4 v0, -0x4

    move v3, v0

    :goto_8
    const/4 v0, 0x4

    if-ge v3, v0, :cond_9

    add-int v0, v6, v4

    add-int v2, v7, v3

    invoke-virtual {p0, v0, v2}, Lcom/dchoc/idead/isometric/IsometricScene;->getTile(II)Lcom/dchoc/idead/isometric/IsometricTile;

    move-result-object v0

    if-eqz v0, :cond_8

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricTile;->getObjects()Ljava/util/Vector;

    move-result-object v8

    const/4 v0, 0x0

    move v2, v0

    :goto_9
    invoke-virtual {v8}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v2, v0, :cond_8

    invoke-virtual {v8, v2}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/isometric/IsometricObject;

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricObject;->getType()I

    move-result v9

    const/4 v10, 0x2

    if-eq v9, v10, :cond_7

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricObject;->getType()I

    move-result v9

    const/4 v10, 0x1

    if-eq v9, v10, :cond_7

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricObject;->getType()I

    move-result v9

    const/4 v10, 0x7

    if-eq v9, v10, :cond_7

    const/4 v9, 0x1

    invoke-virtual {v0, v9}, Lcom/dchoc/idead/isometric/IsometricObject;->setAlerted(Z)V

    iget-object v9, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mAlertedObjects:Ljava/util/Vector;

    invoke-virtual {v9, v0}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    :cond_7
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_9

    :cond_8
    add-int/lit8 v0, v3, 0x1

    move v3, v0

    goto :goto_8

    :cond_9
    add-int/lit8 v0, v4, 0x1

    move v4, v0

    goto :goto_7

    :cond_a
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto/16 :goto_6

    :cond_b
    return-void
.end method

.method public updateDeferredTiles()V
    .locals 12

    const/4 v5, 0x1

    const/4 v1, 0x0

    move v0, v1

    :goto_0
    iget v2, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mRows:I

    if-ge v0, v2, :cond_1

    iget v2, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mColumns:I

    add-int/lit8 v2, v2, -0x1

    :goto_1
    if-ltz v2, :cond_0

    iget-object v3, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mTiles:[[Lcom/dchoc/idead/isometric/IsometricTile;

    aget-object v3, v3, v2

    aget-object v3, v3, v0

    invoke-virtual {v3}, Lcom/dchoc/idead/isometric/IsometricTile;->resetDeferring()V

    add-int/lit8 v2, v2, -0x1

    goto :goto_1

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    move v2, v1

    :goto_2
    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mObjects:[Ljava/util/Vector;

    array-length v0, v0

    if-ge v2, v0, :cond_9

    if-eq v2, v5, :cond_2

    const/4 v0, 0x7

    if-eq v2, v0, :cond_2

    const/4 v0, 0x5

    if-ne v2, v0, :cond_3

    :cond_2
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_2

    :cond_3
    move v3, v1

    :goto_3
    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mObjects:[Ljava/util/Vector;

    aget-object v0, v0, v2

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v3, v0, :cond_2

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mObjects:[Ljava/util/Vector;

    aget-object v0, v0, v2

    invoke-virtual {v0, v3}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/isometric/IsometricObject;

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricObject;->getTileSizeX()I

    move-result v4

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricObject;->getTileSizeY()I

    move-result v9

    if-gt v4, v5, :cond_4

    if-le v9, v5, :cond_8

    :cond_4
    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricObject;->getTile()Lcom/dchoc/idead/isometric/IsometricTile;

    move-result-object v4

    invoke-virtual {v4}, Lcom/dchoc/idead/isometric/IsometricTile;->getColumn()I

    move-result v10

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricObject;->getTile()Lcom/dchoc/idead/isometric/IsometricTile;

    move-result-object v4

    invoke-virtual {v4}, Lcom/dchoc/idead/isometric/IsometricTile;->getRow()I

    move-result v8

    move v7, v8

    :goto_4
    if-ltz v7, :cond_8

    sub-int v4, v8, v9

    if-le v7, v4, :cond_8

    add-int/lit8 v4, v10, -0x1

    move v6, v4

    move v4, v1

    :goto_5
    if-ltz v6, :cond_6

    iget-object v11, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mTiles:[[Lcom/dchoc/idead/isometric/IsometricTile;

    aget-object v11, v11, v6

    aget-object v11, v11, v7

    invoke-virtual {v11}, Lcom/dchoc/idead/isometric/IsometricTile;->isOccupied()Z

    move-result v11

    if-eqz v11, :cond_5

    move v4, v5

    :cond_5
    iget-object v11, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mTiles:[[Lcom/dchoc/idead/isometric/IsometricTile;

    aget-object v11, v11, v6

    aget-object v11, v11, v7

    invoke-virtual {v11}, Lcom/dchoc/idead/isometric/IsometricTile;->isOccupied()Z

    move-result v11

    if-nez v11, :cond_7

    if-eqz v4, :cond_7

    :cond_6
    add-int/lit8 v4, v7, -0x1

    move v7, v4

    goto :goto_4

    :cond_7
    iget-object v11, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mTiles:[[Lcom/dchoc/idead/isometric/IsometricTile;

    aget-object v11, v11, v6

    aget-object v11, v11, v7

    invoke-virtual {v11, v0}, Lcom/dchoc/idead/isometric/IsometricTile;->setDeferring(Lcom/dchoc/idead/isometric/IsometricObject;)V

    add-int/lit8 v6, v6, -0x1

    goto :goto_5

    :cond_8
    add-int/lit8 v0, v3, 0x1

    move v3, v0

    goto :goto_3

    :cond_9
    return-void
.end method

.method public updateHiddenObjects()V
    .locals 3

    iget-short v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mHiddenID:S

    add-int/lit8 v0, v0, 0x1

    int-to-short v0, v0

    iput-short v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mHiddenID:S

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mPlayer:Lcom/dchoc/idead/characters/PlayerCharacter;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mPlayer:Lcom/dchoc/idead/characters/PlayerCharacter;

    invoke-virtual {v0}, Lcom/dchoc/idead/characters/PlayerCharacter;->getTile()Lcom/dchoc/idead/isometric/IsometricTile;

    move-result-object v0

    :goto_0
    if-eqz v0, :cond_0

    const/4 v1, 0x1

    const/4 v2, 0x2

    invoke-static {v0, v1, v2}, Lcom/dchoc/idead/isometric/IsometricUtils;->hideObjectsWithSpiralSearch(Lcom/dchoc/idead/isometric/IsometricTile;II)V

    :cond_0
    return-void

    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public updateNeighbors()V
    .locals 10

    const/4 v3, 0x1

    invoke-static {}, Lcom/dchoc/idead/GameEngine;->getInstance()Lcom/dchoc/idead/GameEngine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/GameEngine;->isVisitingNeighbor()Z

    move-result v0

    if-nez v0, :cond_4

    const/16 v0, 0x12

    invoke-static {v0}, Lcom/dchoc/hud/WindowManager;->getWindow(I)Lcom/dchoc/windows/Window;

    move-result-object v0

    check-cast v0, Lcom/dchoc/windows/WindowSocial;

    invoke-virtual {v0}, Lcom/dchoc/windows/WindowSocial;->getNeighbors()Ljava/util/Vector;

    move-result-object v9

    const/4 v0, 0x0

    move v8, v0

    :goto_0
    invoke-virtual {v9}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v8, v0, :cond_4

    invoke-virtual {v9, v8}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    move-object v7, v0

    check-cast v7, Lcom/dchoc/idead/player/NeighborProfile;

    invoke-virtual {v7}, Lcom/dchoc/idead/player/NeighborProfile;->hasActions()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual {p0, v7}, Lcom/dchoc/idead/isometric/IsometricScene;->getNeighbor(Lcom/dchoc/idead/player/NeighborProfile;)Lcom/dchoc/idead/characters/NeighborCharacter;

    move-result-object v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mPlayer:Lcom/dchoc/idead/characters/PlayerCharacter;

    invoke-virtual {v0}, Lcom/dchoc/idead/characters/PlayerCharacter;->getX()F

    move-result v0

    iget-object v1, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mPlayer:Lcom/dchoc/idead/characters/PlayerCharacter;

    invoke-virtual {v1}, Lcom/dchoc/idead/characters/PlayerCharacter;->getY()F

    move-result v1

    invoke-virtual {p0, v0, v1}, Lcom/dchoc/idead/isometric/IsometricScene;->getTileAt(FF)Lcom/dchoc/idead/isometric/IsometricTile;

    move-result-object v0

    const/4 v1, 0x2

    const/16 v2, 0x32

    move v4, v3

    move v5, v3

    move v6, v3

    invoke-static/range {v0 .. v6}, Lcom/dchoc/idead/isometric/IsometricUtils;->getTileAsSpiralSearch(Lcom/dchoc/idead/isometric/IsometricTile;IIIIZZ)Lcom/dchoc/idead/isometric/IsometricTile;

    move-result-object v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/dchoc/idead/isometric/IsometricScene;->getTileAtCenterOfScreen()Lcom/dchoc/idead/isometric/IsometricTile;

    move-result-object v0

    :cond_0
    invoke-virtual {v7}, Lcom/dchoc/idead/player/NeighborProfile;->isWifiFriend()Z

    move-result v1

    if-eqz v1, :cond_3

    iget-object v1, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mPlayer:Lcom/dchoc/idead/characters/PlayerCharacter;

    invoke-virtual {v1}, Lcom/dchoc/idead/characters/PlayerCharacter;->getAvatar()Lcom/dchoc/idead/player/AvatarDescription;

    move-result-object v1

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricTile;->getX()F

    move-result v2

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricTile;->getY()F

    move-result v0

    invoke-virtual {p0, v7, v1, v2, v0}, Lcom/dchoc/idead/isometric/IsometricScene;->createNeighbor(Lcom/dchoc/idead/player/NeighborProfile;Lcom/dchoc/idead/player/AvatarDescription;FF)Lcom/dchoc/idead/characters/NeighborCharacter;

    move-result-object v0

    :cond_1
    :goto_1
    invoke-virtual {v7}, Lcom/dchoc/idead/player/NeighborProfile;->hasPendingActions()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-static {}, Lcom/dchoc/hud/HUD;->getInGame()Lcom/dchoc/hud/HUDGame;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/dchoc/hud/HUDGame;->addAcceptHelp(Lcom/dchoc/idead/characters/NeighborCharacter;)V

    :cond_2
    add-int/lit8 v0, v8, 0x1

    move v8, v0

    goto :goto_0

    :cond_3
    invoke-virtual {v7}, Lcom/dchoc/idead/player/NeighborProfile;->getActiveAvatar()Lcom/dchoc/idead/player/AvatarDescription;

    move-result-object v1

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricTile;->getX()F

    move-result v2

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricTile;->getY()F

    move-result v0

    invoke-virtual {p0, v7, v1, v2, v0}, Lcom/dchoc/idead/isometric/IsometricScene;->createNeighbor(Lcom/dchoc/idead/player/NeighborProfile;Lcom/dchoc/idead/player/AvatarDescription;FF)Lcom/dchoc/idead/characters/NeighborCharacter;

    move-result-object v0

    goto :goto_1

    :cond_4
    return-void
.end method

.method public updateScale(I)V
    .locals 11

    const/4 v10, 0x1

    const/4 v3, 0x0

    const/high16 v9, 0x42c80000    # 100.0f

    const/high16 v8, 0x40000000    # 2.0f

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v4

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    move-result v5

    iget v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mScale:F

    int-to-float v1, p1

    const v2, 0x3ca3d70a    # 0.02f

    mul-float/2addr v1, v2

    add-float v2, v0, v1

    invoke-static {}, Lcom/dchoc/idead/tuner/Tuner;->getMinZoom()F

    move-result v0

    invoke-static {}, Lcom/dchoc/idead/tuner/Tuner;->getMaxZoom()F

    move-result v1

    cmpg-float v6, v2, v0

    if-gez v6, :cond_0

    :goto_0
    int-to-float v1, v4

    div-float v2, v7, v0

    mul-float/2addr v1, v2

    int-to-float v2, v5

    div-float v4, v7, v0

    mul-float/2addr v2, v4

    iget-object v4, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mCamera:Lcom/dchoc/idead/isometric/Camera;

    invoke-virtual {v4}, Lcom/dchoc/idead/isometric/Camera;->getX()F

    move-result v4

    iget-object v5, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mCamera:Lcom/dchoc/idead/isometric/Camera;

    invoke-virtual {v5}, Lcom/dchoc/idead/isometric/Camera;->getWidth()F

    move-result v5

    sub-float v5, v1, v5

    div-float/2addr v5, v8

    sub-float/2addr v4, v5

    iget-object v5, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mCamera:Lcom/dchoc/idead/isometric/Camera;

    invoke-virtual {v5}, Lcom/dchoc/idead/isometric/Camera;->getY()F

    move-result v5

    iget-object v6, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mCamera:Lcom/dchoc/idead/isometric/Camera;

    invoke-virtual {v6}, Lcom/dchoc/idead/isometric/Camera;->getHeight()F

    move-result v6

    sub-float v6, v2, v6

    div-float/2addr v6, v8

    sub-float/2addr v5, v6

    iget-object v6, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mCamera:Lcom/dchoc/idead/isometric/Camera;

    invoke-virtual {v6, v4, v5, v1, v2}, Lcom/dchoc/idead/isometric/Camera;->set(FFFF)V

    iput v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mScale:F

    iget v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mScale:F

    invoke-static {}, Lcom/dchoc/idead/tuner/Tuner;->getInitialZoom()F

    move-result v1

    cmpg-float v0, v0, v1

    if-gez v0, :cond_1

    invoke-static {}, Lcom/dchoc/idead/tuner/Tuner;->getInitialPlayerSpeed()F

    move-result v0

    invoke-static {}, Lcom/dchoc/idead/tuner/Tuner;->getInitialZoom()F

    move-result v1

    iget v2, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mScale:F

    sub-float/2addr v1, v2

    mul-float/2addr v1, v9

    add-float/2addr v0, v1

    invoke-static {v0}, Lcom/dchoc/idead/tuner/Tuner;->setPlayerSpeed(F)V

    invoke-static {}, Lcom/dchoc/idead/tuner/Tuner;->getInitialZombieSpeed()F

    move-result v0

    invoke-static {}, Lcom/dchoc/idead/tuner/Tuner;->getInitialZoom()F

    move-result v1

    iget v2, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mScale:F

    sub-float/2addr v1, v2

    const/high16 v2, 0x40c00000    # 6.0f

    div-float/2addr v1, v2

    mul-float/2addr v1, v9

    add-float/2addr v0, v1

    invoke-static {v0}, Lcom/dchoc/idead/tuner/Tuner;->setZombieSpeed(F)V

    :goto_1
    move v1, v3

    :goto_2
    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mObjects:[Ljava/util/Vector;

    aget-object v0, v0, v10

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_2

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mObjects:[Ljava/util/Vector;

    aget-object v0, v0, v10

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/characters/PlayerCharacter;

    invoke-static {}, Lcom/dchoc/idead/tuner/Tuner;->getPlayerSpeed()F

    move-result v2

    invoke-virtual {v0, v2}, Lcom/dchoc/idead/characters/PlayerCharacter;->setInitialSpeed(F)V

    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_2

    :cond_0
    cmpl-float v0, v2, v1

    if-lez v0, :cond_4

    move v0, v1

    goto/16 :goto_0

    :cond_1
    invoke-static {}, Lcom/dchoc/idead/tuner/Tuner;->getInitialPlayerSpeed()F

    move-result v0

    invoke-static {v0}, Lcom/dchoc/idead/tuner/Tuner;->setPlayerSpeed(F)V

    invoke-static {}, Lcom/dchoc/idead/tuner/Tuner;->getInitialZombieSpeed()F

    move-result v0

    invoke-static {v0}, Lcom/dchoc/idead/tuner/Tuner;->setZombieSpeed(F)V

    goto :goto_1

    :cond_2
    :goto_3
    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mObjects:[Ljava/util/Vector;

    const/4 v1, 0x2

    aget-object v0, v0, v1

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v3, v0, :cond_3

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricScene;->mObjects:[Ljava/util/Vector;

    const/4 v1, 0x2

    aget-object v0, v0, v1

    invoke-virtual {v0, v3}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/characters/ZombieCharacter;

    invoke-static {}, Lcom/dchoc/idead/tuner/Tuner;->getZombieSpeed()F

    move-result v1

    invoke-virtual {v0, v1}, Lcom/dchoc/idead/characters/ZombieCharacter;->setInitialSpeed(F)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_3

    :cond_3
    return-void

    :cond_4
    move v0, v2

    goto/16 :goto_0
.end method
