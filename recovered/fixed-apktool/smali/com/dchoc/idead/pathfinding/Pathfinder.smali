.class public Lcom/dchoc/idead/pathfinding/Pathfinder;
.super Ljava/lang/Object;


# static fields
.field public static final ALLOW_DIAGONAL_MOVES:Z = true

.field public static final DIAGONAL_COST:I = 0xe

.field public static final INITIAL_PATH_CAPACITY:I = 0x30

.field public static final INITIAL_TILE_CAPACITY:I = 0x18

.field public static final VERTICAL_COST:I = 0xa

.field private static smInstance:Lcom/dchoc/idead/pathfinding/Pathfinder;


# instance fields
.field private mAccessible:Ljava/util/Vector;

.field private mOpen:Lcom/dchoc/collection/BinaryHeap;

.field private mPath:Ljava/util/Vector;

.field private mPathID:S

.field private mScene:Lcom/dchoc/idead/isometric/IsometricScene;


# direct methods
.method public constructor <init>(Lcom/dchoc/idead/isometric/IsometricScene;)V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dchoc/idead/pathfinding/Pathfinder;->mScene:Lcom/dchoc/idead/isometric/IsometricScene;

    sput-object p0, Lcom/dchoc/idead/pathfinding/Pathfinder;->smInstance:Lcom/dchoc/idead/pathfinding/Pathfinder;

    const/4 v0, 0x0

    iput-short v0, p0, Lcom/dchoc/idead/pathfinding/Pathfinder;->mPathID:S

    new-instance v0, Ljava/util/Vector;

    const/16 v1, 0x30

    invoke-direct {v0, v1}, Ljava/util/Vector;-><init>(I)V

    iput-object v0, p0, Lcom/dchoc/idead/pathfinding/Pathfinder;->mPath:Ljava/util/Vector;

    new-instance v0, Lcom/dchoc/collection/BinaryHeap;

    invoke-virtual {p1}, Lcom/dchoc/idead/isometric/IsometricScene;->getColumns()I

    move-result v1

    invoke-virtual {p1}, Lcom/dchoc/idead/isometric/IsometricScene;->getRows()I

    move-result v2

    mul-int/2addr v1, v2

    div-int/lit8 v1, v1, 0x2

    invoke-direct {v0, v1}, Lcom/dchoc/collection/BinaryHeap;-><init>(I)V

    iput-object v0, p0, Lcom/dchoc/idead/pathfinding/Pathfinder;->mOpen:Lcom/dchoc/collection/BinaryHeap;

    new-instance v0, Ljava/util/Vector;

    invoke-virtual {p1}, Lcom/dchoc/idead/isometric/IsometricScene;->getColumns()I

    move-result v1

    invoke-virtual {p1}, Lcom/dchoc/idead/isometric/IsometricScene;->getRows()I

    move-result v2

    mul-int/2addr v1, v2

    invoke-direct {v0, v1}, Ljava/util/Vector;-><init>(I)V

    iput-object v0, p0, Lcom/dchoc/idead/pathfinding/Pathfinder;->mAccessible:Ljava/util/Vector;

    return-void
.end method

.method private addToOpen(Lcom/dchoc/idead/pathfinding/PathNode;IILcom/dchoc/idead/pathfinding/PathNode;)V
    .locals 2

    int-to-short v0, p2

    int-to-short v1, p3

    invoke-virtual {p1, v0, v1}, Lcom/dchoc/idead/pathfinding/PathNode;->setCost(SS)V

    invoke-virtual {p1, p4}, Lcom/dchoc/idead/pathfinding/PathNode;->setParent(Lcom/dchoc/idead/pathfinding/PathNode;)V

    iget-object v0, p0, Lcom/dchoc/idead/pathfinding/Pathfinder;->mOpen:Lcom/dchoc/collection/BinaryHeap;

    invoke-virtual {v0, p1}, Lcom/dchoc/collection/BinaryHeap;->add(Lcom/dchoc/collection/BinaryHeapObject;)V

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcom/dchoc/idead/pathfinding/PathNode;->setOpen(Z)V

    return-void
.end method

.method private calculateHeurestic(Lcom/dchoc/idead/pathfinding/PathNode;Lcom/dchoc/idead/pathfinding/PathNode;)I
    .locals 3

    invoke-virtual {p1}, Lcom/dchoc/idead/pathfinding/PathNode;->getColumn()I

    move-result v0

    invoke-virtual {p2}, Lcom/dchoc/idead/pathfinding/PathNode;->getColumn()I

    move-result v1

    if-eq v0, v1, :cond_0

    invoke-virtual {p1}, Lcom/dchoc/idead/pathfinding/PathNode;->getRow()I

    move-result v0

    invoke-virtual {p2}, Lcom/dchoc/idead/pathfinding/PathNode;->getRow()I

    move-result v1

    if-eq v0, v1, :cond_0

    invoke-virtual {p2}, Lcom/dchoc/idead/pathfinding/PathNode;->getColumn()I

    move-result v0

    invoke-virtual {p1}, Lcom/dchoc/idead/pathfinding/PathNode;->getColumn()I

    move-result v1

    sub-int/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    invoke-virtual {p2}, Lcom/dchoc/idead/pathfinding/PathNode;->getRow()I

    move-result v1

    invoke-virtual {p1}, Lcom/dchoc/idead/pathfinding/PathNode;->getRow()I

    move-result v2

    sub-int/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0xa

    add-int/lit8 v0, v0, 0xe

    :goto_0
    return v0

    :cond_0
    invoke-virtual {p2}, Lcom/dchoc/idead/pathfinding/PathNode;->getColumn()I

    move-result v0

    invoke-virtual {p1}, Lcom/dchoc/idead/pathfinding/PathNode;->getColumn()I

    move-result v1

    sub-int/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    invoke-virtual {p2}, Lcom/dchoc/idead/pathfinding/PathNode;->getRow()I

    move-result v1

    invoke-virtual {p1}, Lcom/dchoc/idead/pathfinding/PathNode;->getRow()I

    move-result v2

    sub-int/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0xa

    add-int/lit8 v0, v0, 0xa

    goto :goto_0
.end method

.method public static getInstance()Lcom/dchoc/idead/pathfinding/Pathfinder;
    .locals 1

    sget-object v0, Lcom/dchoc/idead/pathfinding/Pathfinder;->smInstance:Lcom/dchoc/idead/pathfinding/Pathfinder;

    return-object v0
.end method

.method private removeFromOpen()Lcom/dchoc/idead/pathfinding/PathNode;
    .locals 2

    iget-object v0, p0, Lcom/dchoc/idead/pathfinding/Pathfinder;->mOpen:Lcom/dchoc/collection/BinaryHeap;

    invoke-virtual {v0}, Lcom/dchoc/collection/BinaryHeap;->removeFirst()Lcom/dchoc/collection/BinaryHeapObject;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/pathfinding/PathNode;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/dchoc/idead/pathfinding/PathNode;->setOpen(Z)V

    return-object v0
.end method


# virtual methods
.method public findPath(FFFFZZ)Ljava/util/Vector;
    .locals 8

    iget-object v0, p0, Lcom/dchoc/idead/pathfinding/Pathfinder;->mPath:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->removeAllElements()V

    iget-object v5, p0, Lcom/dchoc/idead/pathfinding/Pathfinder;->mPath:Ljava/util/Vector;

    move-object v0, p0

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move v6, p5

    move v7, p6

    invoke-virtual/range {v0 .. v7}, Lcom/dchoc/idead/pathfinding/Pathfinder;->findPath(FFFFLjava/util/Vector;ZZ)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/pathfinding/Pathfinder;->mPath:Ljava/util/Vector;

    :goto_0
    return-object v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public findPath(FFFFLjava/util/Vector;ZZ)Z
    .locals 10

    iget-object v0, p0, Lcom/dchoc/idead/pathfinding/Pathfinder;->mScene:Lcom/dchoc/idead/isometric/IsometricScene;

    invoke-virtual {v0, p1, p2}, Lcom/dchoc/idead/isometric/IsometricScene;->getTileAt(FF)Lcom/dchoc/idead/isometric/IsometricTile;

    move-result-object v4

    iget-object v0, p0, Lcom/dchoc/idead/pathfinding/Pathfinder;->mScene:Lcom/dchoc/idead/isometric/IsometricScene;

    invoke-virtual {v0, p3, p4}, Lcom/dchoc/idead/isometric/IsometricScene;->getTileAt(FF)Lcom/dchoc/idead/isometric/IsometricTile;

    move-result-object v5

    if-ne v4, v5, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    if-eqz v4, :cond_1

    if-eqz v5, :cond_1

    invoke-virtual {v5}, Lcom/dchoc/idead/pathfinding/PathNode;->isOccupied()Z

    move-result v0

    if-eqz v0, :cond_2

    :cond_1
    const/4 v0, 0x0

    goto :goto_0

    :cond_2
    iget-object v0, p0, Lcom/dchoc/idead/pathfinding/Pathfinder;->mOpen:Lcom/dchoc/collection/BinaryHeap;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/dchoc/collection/BinaryHeap;->removeAll(Z)V

    iget-short v0, p0, Lcom/dchoc/idead/pathfinding/Pathfinder;->mPathID:S

    add-int/lit8 v0, v0, 0x1

    int-to-short v0, v0

    iput-short v0, p0, Lcom/dchoc/idead/pathfinding/Pathfinder;->mPathID:S

    iget-short v0, p0, Lcom/dchoc/idead/pathfinding/Pathfinder;->mPathID:S

    const/4 v1, 0x0

    invoke-virtual {v4, v0, v1}, Lcom/dchoc/idead/pathfinding/PathNode;->setPathID(SZ)V

    iget-short v0, p0, Lcom/dchoc/idead/pathfinding/Pathfinder;->mPathID:S

    const/4 v1, 0x0

    invoke-virtual {v5, v0, v1}, Lcom/dchoc/idead/pathfinding/PathNode;->setPathID(SZ)V

    const/4 v0, 0x0

    invoke-direct {p0, v4, v5}, Lcom/dchoc/idead/pathfinding/Pathfinder;->calculateHeurestic(Lcom/dchoc/idead/pathfinding/PathNode;Lcom/dchoc/idead/pathfinding/PathNode;)I

    move-result v1

    const/4 v2, 0x0

    invoke-direct {p0, v4, v0, v1, v2}, Lcom/dchoc/idead/pathfinding/Pathfinder;->addToOpen(Lcom/dchoc/idead/pathfinding/PathNode;IILcom/dchoc/idead/pathfinding/PathNode;)V

    :goto_1
    iget-object v0, p0, Lcom/dchoc/idead/pathfinding/Pathfinder;->mOpen:Lcom/dchoc/collection/BinaryHeap;

    invoke-virtual {v0}, Lcom/dchoc/collection/BinaryHeap;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_e

    invoke-direct {p0}, Lcom/dchoc/idead/pathfinding/Pathfinder;->removeFromOpen()Lcom/dchoc/idead/pathfinding/PathNode;

    move-result-object v3

    invoke-virtual {v3}, Lcom/dchoc/idead/pathfinding/PathNode;->getColumn()I

    move-result v0

    invoke-virtual {v5}, Lcom/dchoc/idead/pathfinding/PathNode;->getColumn()I

    move-result v1

    if-ne v0, v1, :cond_5

    invoke-virtual {v3}, Lcom/dchoc/idead/pathfinding/PathNode;->getRow()I

    move-result v0

    invoke-virtual {v5}, Lcom/dchoc/idead/pathfinding/PathNode;->getRow()I

    move-result v1

    if-ne v0, v1, :cond_5

    move-object v0, v3

    :goto_2
    if-eqz v0, :cond_4

    if-eq v0, v4, :cond_3

    if-eq v0, v5, :cond_3

    invoke-virtual {p5, v0}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    :cond_3
    invoke-virtual {v0}, Lcom/dchoc/idead/pathfinding/PathNode;->getParent()Lcom/dchoc/idead/pathfinding/PathNode;

    move-result-object v0

    goto :goto_2

    :cond_4
    const/4 v0, 0x1

    goto :goto_0

    :cond_5
    const/4 v0, -0x1

    move v2, v0

    :goto_3
    const/4 v0, 0x2

    if-ge v2, v0, :cond_d

    const/4 v0, -0x1

    move v1, v0

    :goto_4
    const/4 v0, 0x2

    if-ge v1, v0, :cond_c

    if-nez v2, :cond_7

    if-nez v1, :cond_7

    :cond_6
    :goto_5
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_4

    :cond_7
    invoke-virtual {v3}, Lcom/dchoc/idead/pathfinding/PathNode;->getColumn()I

    move-result v0

    add-int/2addr v0, v2

    invoke-virtual {v3}, Lcom/dchoc/idead/pathfinding/PathNode;->getRow()I

    move-result v6

    add-int/2addr v6, v1

    iget-object v7, p0, Lcom/dchoc/idead/pathfinding/Pathfinder;->mScene:Lcom/dchoc/idead/isometric/IsometricScene;

    invoke-virtual {v7, v0, v6}, Lcom/dchoc/idead/isometric/IsometricScene;->getTile(II)Lcom/dchoc/idead/isometric/IsometricTile;

    move-result-object v7

    if-eqz v7, :cond_6

    iget-short v8, p0, Lcom/dchoc/idead/pathfinding/Pathfinder;->mPathID:S

    const/4 v9, 0x0

    invoke-virtual {v7, v8, v9}, Lcom/dchoc/idead/isometric/IsometricTile;->setPathID(SZ)V

    invoke-virtual {v7}, Lcom/dchoc/idead/isometric/IsometricTile;->isOccupied()Z

    move-result v8

    if-nez v8, :cond_6

    invoke-virtual {v7}, Lcom/dchoc/idead/isometric/IsometricTile;->isClosed()Z

    move-result v8

    if-nez v8, :cond_6

    if-nez p6, :cond_8

    if-nez p6, :cond_6

    invoke-virtual {v7}, Lcom/dchoc/idead/isometric/IsometricTile;->hasFence()Z

    move-result v8

    if-nez v8, :cond_6

    :cond_8
    if-nez p7, :cond_9

    if-nez p7, :cond_6

    invoke-virtual {v7}, Lcom/dchoc/idead/isometric/IsometricTile;->hasZombie()Z

    move-result v8

    if-nez v8, :cond_6

    :cond_9
    invoke-virtual {v3}, Lcom/dchoc/idead/pathfinding/PathNode;->getColumn()I

    move-result v8

    if-eq v0, v8, :cond_a

    invoke-virtual {v3}, Lcom/dchoc/idead/pathfinding/PathNode;->getRow()I

    move-result v0

    if-eq v6, v0, :cond_a

    const/16 v0, 0xe

    :goto_6
    invoke-virtual {v7}, Lcom/dchoc/idead/isometric/IsometricTile;->isOpen()Z

    move-result v6

    if-nez v6, :cond_b

    invoke-direct {p0, v7, v5}, Lcom/dchoc/idead/pathfinding/Pathfinder;->calculateHeurestic(Lcom/dchoc/idead/pathfinding/PathNode;Lcom/dchoc/idead/pathfinding/PathNode;)I

    move-result v6

    invoke-direct {p0, v7, v0, v6, v3}, Lcom/dchoc/idead/pathfinding/Pathfinder;->addToOpen(Lcom/dchoc/idead/pathfinding/PathNode;IILcom/dchoc/idead/pathfinding/PathNode;)V

    goto :goto_5

    :cond_a
    const/16 v0, 0xa

    goto :goto_6

    :cond_b
    invoke-virtual {v3}, Lcom/dchoc/idead/pathfinding/PathNode;->getG()S

    move-result v6

    add-int/2addr v0, v6

    int-to-short v0, v0

    invoke-virtual {v7}, Lcom/dchoc/idead/isometric/IsometricTile;->getG()S

    move-result v6

    if-le v6, v0, :cond_6

    invoke-virtual {v7}, Lcom/dchoc/idead/isometric/IsometricTile;->getH()S

    move-result v6

    invoke-virtual {v7, v0, v6}, Lcom/dchoc/idead/isometric/IsometricTile;->setCost(SS)V

    invoke-virtual {v7, v3}, Lcom/dchoc/idead/isometric/IsometricTile;->setParent(Lcom/dchoc/idead/pathfinding/PathNode;)V

    iget-object v0, p0, Lcom/dchoc/idead/pathfinding/Pathfinder;->mOpen:Lcom/dchoc/collection/BinaryHeap;

    invoke-virtual {v0, v7}, Lcom/dchoc/collection/BinaryHeap;->percolateUp(Lcom/dchoc/collection/BinaryHeapObject;)V

    goto :goto_5

    :cond_c
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto/16 :goto_3

    :cond_d
    const/4 v0, 0x1

    invoke-virtual {v3, v0}, Lcom/dchoc/idead/pathfinding/PathNode;->setClosed(Z)V

    goto/16 :goto_1

    :cond_e
    const/4 v0, 0x0

    goto/16 :goto_0
.end method

.method public getPathID()I
    .locals 1

    iget-short v0, p0, Lcom/dchoc/idead/pathfinding/Pathfinder;->mPathID:S

    return v0
.end method

.method public updateAccessibleNodes()V
    .locals 8

    const/4 v1, 0x0

    const/4 v3, 0x1

    iget-short v0, p0, Lcom/dchoc/idead/pathfinding/Pathfinder;->mPathID:S

    add-int/lit8 v0, v0, 0x1

    int-to-short v0, v0

    iput-short v0, p0, Lcom/dchoc/idead/pathfinding/Pathfinder;->mPathID:S

    move v0, v1

    :goto_0
    iget-object v2, p0, Lcom/dchoc/idead/pathfinding/Pathfinder;->mScene:Lcom/dchoc/idead/isometric/IsometricScene;

    invoke-virtual {v2}, Lcom/dchoc/idead/isometric/IsometricScene;->getColumns()I

    move-result v2

    if-ge v0, v2, :cond_4

    iget-object v2, p0, Lcom/dchoc/idead/pathfinding/Pathfinder;->mScene:Lcom/dchoc/idead/isometric/IsometricScene;

    invoke-virtual {v2, v0, v1}, Lcom/dchoc/idead/isometric/IsometricScene;->getTile(II)Lcom/dchoc/idead/isometric/IsometricTile;

    move-result-object v4

    iget-short v2, p0, Lcom/dchoc/idead/pathfinding/Pathfinder;->mPathID:S

    invoke-virtual {v4, v2, v3}, Lcom/dchoc/idead/isometric/IsometricTile;->setPathID(SZ)V

    invoke-virtual {v4}, Lcom/dchoc/idead/isometric/IsometricTile;->hasFence()Z

    move-result v2

    if-nez v2, :cond_2

    invoke-virtual {v4}, Lcom/dchoc/idead/isometric/IsometricTile;->isOccupied()Z

    move-result v2

    if-nez v2, :cond_2

    move v2, v3

    :goto_1
    invoke-virtual {v4, v2}, Lcom/dchoc/idead/isometric/IsometricTile;->setAccessible(Z)V

    invoke-virtual {v4}, Lcom/dchoc/idead/isometric/IsometricTile;->isAccessible()Z

    move-result v2

    if-eqz v2, :cond_0

    iget-object v2, p0, Lcom/dchoc/idead/pathfinding/Pathfinder;->mAccessible:Ljava/util/Vector;

    invoke-virtual {v2, v4}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    :cond_0
    iget-object v2, p0, Lcom/dchoc/idead/pathfinding/Pathfinder;->mScene:Lcom/dchoc/idead/isometric/IsometricScene;

    iget-object v4, p0, Lcom/dchoc/idead/pathfinding/Pathfinder;->mScene:Lcom/dchoc/idead/isometric/IsometricScene;

    invoke-virtual {v4}, Lcom/dchoc/idead/isometric/IsometricScene;->getRows()I

    move-result v4

    add-int/lit8 v4, v4, -0x1

    invoke-virtual {v2, v0, v4}, Lcom/dchoc/idead/isometric/IsometricScene;->getTile(II)Lcom/dchoc/idead/isometric/IsometricTile;

    move-result-object v4

    iget-short v2, p0, Lcom/dchoc/idead/pathfinding/Pathfinder;->mPathID:S

    invoke-virtual {v4, v2, v3}, Lcom/dchoc/idead/isometric/IsometricTile;->setPathID(SZ)V

    invoke-virtual {v4}, Lcom/dchoc/idead/isometric/IsometricTile;->hasFence()Z

    move-result v2

    if-nez v2, :cond_3

    invoke-virtual {v4}, Lcom/dchoc/idead/isometric/IsometricTile;->isOccupied()Z

    move-result v2

    if-nez v2, :cond_3

    move v2, v3

    :goto_2
    invoke-virtual {v4, v2}, Lcom/dchoc/idead/isometric/IsometricTile;->setAccessible(Z)V

    invoke-virtual {v4}, Lcom/dchoc/idead/isometric/IsometricTile;->isAccessible()Z

    move-result v2

    if-eqz v2, :cond_1

    iget-object v2, p0, Lcom/dchoc/idead/pathfinding/Pathfinder;->mAccessible:Ljava/util/Vector;

    invoke-virtual {v2, v4}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    move v2, v1

    goto :goto_1

    :cond_3
    move v2, v1

    goto :goto_2

    :cond_4
    move v0, v1

    :goto_3
    iget-object v2, p0, Lcom/dchoc/idead/pathfinding/Pathfinder;->mScene:Lcom/dchoc/idead/isometric/IsometricScene;

    invoke-virtual {v2}, Lcom/dchoc/idead/isometric/IsometricScene;->getRows()I

    move-result v2

    if-ge v0, v2, :cond_9

    iget-object v2, p0, Lcom/dchoc/idead/pathfinding/Pathfinder;->mScene:Lcom/dchoc/idead/isometric/IsometricScene;

    invoke-virtual {v2, v1, v0}, Lcom/dchoc/idead/isometric/IsometricScene;->getTile(II)Lcom/dchoc/idead/isometric/IsometricTile;

    move-result-object v4

    iget-short v2, p0, Lcom/dchoc/idead/pathfinding/Pathfinder;->mPathID:S

    invoke-virtual {v4, v2, v3}, Lcom/dchoc/idead/isometric/IsometricTile;->setPathID(SZ)V

    invoke-virtual {v4}, Lcom/dchoc/idead/isometric/IsometricTile;->hasFence()Z

    move-result v2

    if-nez v2, :cond_7

    invoke-virtual {v4}, Lcom/dchoc/idead/isometric/IsometricTile;->isOccupied()Z

    move-result v2

    if-nez v2, :cond_7

    move v2, v3

    :goto_4
    invoke-virtual {v4, v2}, Lcom/dchoc/idead/isometric/IsometricTile;->setAccessible(Z)V

    invoke-virtual {v4}, Lcom/dchoc/idead/isometric/IsometricTile;->isAccessible()Z

    move-result v2

    if-eqz v2, :cond_5

    iget-object v2, p0, Lcom/dchoc/idead/pathfinding/Pathfinder;->mAccessible:Ljava/util/Vector;

    invoke-virtual {v2, v4}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    :cond_5
    iget-object v2, p0, Lcom/dchoc/idead/pathfinding/Pathfinder;->mScene:Lcom/dchoc/idead/isometric/IsometricScene;

    iget-object v4, p0, Lcom/dchoc/idead/pathfinding/Pathfinder;->mScene:Lcom/dchoc/idead/isometric/IsometricScene;

    invoke-virtual {v4}, Lcom/dchoc/idead/isometric/IsometricScene;->getColumns()I

    move-result v4

    add-int/lit8 v4, v4, -0x1

    invoke-virtual {v2, v4, v0}, Lcom/dchoc/idead/isometric/IsometricScene;->getTile(II)Lcom/dchoc/idead/isometric/IsometricTile;

    move-result-object v4

    iget-short v2, p0, Lcom/dchoc/idead/pathfinding/Pathfinder;->mPathID:S

    invoke-virtual {v4, v2, v3}, Lcom/dchoc/idead/isometric/IsometricTile;->setPathID(SZ)V

    invoke-virtual {v4}, Lcom/dchoc/idead/isometric/IsometricTile;->hasFence()Z

    move-result v2

    if-nez v2, :cond_8

    invoke-virtual {v4}, Lcom/dchoc/idead/isometric/IsometricTile;->isOccupied()Z

    move-result v2

    if-nez v2, :cond_8

    move v2, v3

    :goto_5
    invoke-virtual {v4, v2}, Lcom/dchoc/idead/isometric/IsometricTile;->setAccessible(Z)V

    invoke-virtual {v4}, Lcom/dchoc/idead/isometric/IsometricTile;->isAccessible()Z

    move-result v2

    if-eqz v2, :cond_6

    iget-object v2, p0, Lcom/dchoc/idead/pathfinding/Pathfinder;->mAccessible:Ljava/util/Vector;

    invoke-virtual {v2, v4}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    :cond_6
    add-int/lit8 v0, v0, 0x1

    goto :goto_3

    :cond_7
    move v2, v1

    goto :goto_4

    :cond_8
    move v2, v1

    goto :goto_5

    :cond_9
    iget-object v0, p0, Lcom/dchoc/idead/pathfinding/Pathfinder;->mAccessible:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_f

    iget-object v0, p0, Lcom/dchoc/idead/pathfinding/Pathfinder;->mAccessible:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->lastElement()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/isometric/IsometricTile;

    iget-object v2, p0, Lcom/dchoc/idead/pathfinding/Pathfinder;->mAccessible:Ljava/util/Vector;

    iget-object v4, p0, Lcom/dchoc/idead/pathfinding/Pathfinder;->mAccessible:Ljava/util/Vector;

    invoke-virtual {v4}, Ljava/util/Vector;->size()I

    move-result v4

    add-int/lit8 v4, v4, -0x1

    invoke-virtual {v2, v4}, Ljava/util/Vector;->removeElementAt(I)V

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricTile;->getColumn()I

    move-result v5

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricTile;->getRow()I

    move-result v6

    move v4, v1

    :goto_6
    const/4 v0, 0x4

    if-ge v4, v0, :cond_9

    const/4 v0, 0x0

    if-nez v4, :cond_b

    iget-object v0, p0, Lcom/dchoc/idead/pathfinding/Pathfinder;->mScene:Lcom/dchoc/idead/isometric/IsometricScene;

    add-int/lit8 v2, v6, -0x1

    invoke-virtual {v0, v5, v2}, Lcom/dchoc/idead/isometric/IsometricScene;->getTile(II)Lcom/dchoc/idead/isometric/IsometricTile;

    move-result-object v0

    move-object v2, v0

    :goto_7
    if-eqz v2, :cond_a

    invoke-virtual {v2}, Lcom/dchoc/idead/isometric/IsometricTile;->getPathID()S

    move-result v0

    iget-short v7, p0, Lcom/dchoc/idead/pathfinding/Pathfinder;->mPathID:S

    if-eq v0, v7, :cond_a

    iget-short v0, p0, Lcom/dchoc/idead/pathfinding/Pathfinder;->mPathID:S

    invoke-virtual {v2, v0, v3}, Lcom/dchoc/idead/isometric/IsometricTile;->setPathID(SZ)V

    invoke-virtual {v2}, Lcom/dchoc/idead/isometric/IsometricTile;->hasFence()Z

    move-result v0

    if-nez v0, :cond_e

    invoke-virtual {v2}, Lcom/dchoc/idead/isometric/IsometricTile;->isOccupied()Z

    move-result v0

    if-nez v0, :cond_e

    move v0, v3

    :goto_8
    invoke-virtual {v2, v0}, Lcom/dchoc/idead/isometric/IsometricTile;->setAccessible(Z)V

    if-eqz v0, :cond_a

    iget-object v0, p0, Lcom/dchoc/idead/pathfinding/Pathfinder;->mAccessible:Ljava/util/Vector;

    invoke-virtual {v0, v2}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    :cond_a
    add-int/lit8 v0, v4, 0x1

    move v4, v0

    goto :goto_6

    :cond_b
    if-ne v4, v3, :cond_c

    iget-object v0, p0, Lcom/dchoc/idead/pathfinding/Pathfinder;->mScene:Lcom/dchoc/idead/isometric/IsometricScene;

    add-int/lit8 v2, v6, 0x1

    invoke-virtual {v0, v5, v2}, Lcom/dchoc/idead/isometric/IsometricScene;->getTile(II)Lcom/dchoc/idead/isometric/IsometricTile;

    move-result-object v0

    move-object v2, v0

    goto :goto_7

    :cond_c
    const/4 v2, 0x2

    if-ne v4, v2, :cond_d

    iget-object v0, p0, Lcom/dchoc/idead/pathfinding/Pathfinder;->mScene:Lcom/dchoc/idead/isometric/IsometricScene;

    add-int/lit8 v2, v5, -0x1

    invoke-virtual {v0, v2, v6}, Lcom/dchoc/idead/isometric/IsometricScene;->getTile(II)Lcom/dchoc/idead/isometric/IsometricTile;

    move-result-object v0

    move-object v2, v0

    goto :goto_7

    :cond_d
    const/4 v2, 0x3

    if-ne v4, v2, :cond_10

    iget-object v0, p0, Lcom/dchoc/idead/pathfinding/Pathfinder;->mScene:Lcom/dchoc/idead/isometric/IsometricScene;

    add-int/lit8 v2, v5, 0x1

    invoke-virtual {v0, v2, v6}, Lcom/dchoc/idead/isometric/IsometricScene;->getTile(II)Lcom/dchoc/idead/isometric/IsometricTile;

    move-result-object v0

    move-object v2, v0

    goto :goto_7

    :cond_e
    move v0, v1

    goto :goto_8

    :cond_f
    return-void

    :cond_10
    move-object v2, v0

    goto :goto_7
.end method
