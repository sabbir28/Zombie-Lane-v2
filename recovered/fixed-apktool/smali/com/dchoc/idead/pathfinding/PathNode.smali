.class public Lcom/dchoc/idead/pathfinding/PathNode;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/dchoc/collection/BinaryHeapObject;


# instance fields
.field private mAccessible:Z

.field private mClosed:Z

.field protected mColumn:B

.field private mG:S

.field private mH:S

.field private mHeap:I

.field protected mOccupied:Z

.field private mOpen:Z

.field private mParent:Lcom/dchoc/idead/pathfinding/PathNode;

.field private mPathID:S

.field protected mRow:B


# direct methods
.method public constructor <init>(BB)V
    .locals 2

    const/4 v1, 0x0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-byte p1, p0, Lcom/dchoc/idead/pathfinding/PathNode;->mColumn:B

    iput-byte p2, p0, Lcom/dchoc/idead/pathfinding/PathNode;->mRow:B

    iput-short v1, p0, Lcom/dchoc/idead/pathfinding/PathNode;->mPathID:S

    const/4 v0, -0x1

    iput v0, p0, Lcom/dchoc/idead/pathfinding/PathNode;->mHeap:I

    iput-boolean v1, p0, Lcom/dchoc/idead/pathfinding/PathNode;->mOccupied:Z

    iput-boolean v1, p0, Lcom/dchoc/idead/pathfinding/PathNode;->mAccessible:Z

    return-void
.end method


# virtual methods
.method public compare(Lcom/dchoc/collection/BinaryHeapObject;)I
    .locals 2

    check-cast p1, Lcom/dchoc/idead/pathfinding/PathNode;

    invoke-virtual {p0}, Lcom/dchoc/idead/pathfinding/PathNode;->getCost()S

    move-result v0

    invoke-virtual {p1}, Lcom/dchoc/idead/pathfinding/PathNode;->getCost()S

    move-result v1

    sub-int/2addr v0, v1

    return v0
.end method

.method public getColumn()I
    .locals 1

    iget-byte v0, p0, Lcom/dchoc/idead/pathfinding/PathNode;->mColumn:B

    return v0
.end method

.method public getCost()S
    .locals 2

    iget-short v0, p0, Lcom/dchoc/idead/pathfinding/PathNode;->mG:S

    iget-short v1, p0, Lcom/dchoc/idead/pathfinding/PathNode;->mH:S

    add-int/2addr v0, v1

    int-to-short v0, v0

    return v0
.end method

.method public getG()S
    .locals 1

    iget-short v0, p0, Lcom/dchoc/idead/pathfinding/PathNode;->mG:S

    return v0
.end method

.method public getH()S
    .locals 1

    iget-short v0, p0, Lcom/dchoc/idead/pathfinding/PathNode;->mH:S

    return v0
.end method

.method public getHeap()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/pathfinding/PathNode;->mHeap:I

    return v0
.end method

.method public getParent()Lcom/dchoc/idead/pathfinding/PathNode;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/pathfinding/PathNode;->mParent:Lcom/dchoc/idead/pathfinding/PathNode;

    return-object v0
.end method

.method public getPathID()S
    .locals 1

    iget-short v0, p0, Lcom/dchoc/idead/pathfinding/PathNode;->mPathID:S

    return v0
.end method

.method public getRow()I
    .locals 1

    iget-byte v0, p0, Lcom/dchoc/idead/pathfinding/PathNode;->mRow:B

    return v0
.end method

.method public isAccessible()Z
    .locals 2

    invoke-static {}, Lcom/dchoc/idead/pathfinding/Pathfinder;->getInstance()Lcom/dchoc/idead/pathfinding/Pathfinder;

    move-result-object v0

    iget-short v1, p0, Lcom/dchoc/idead/pathfinding/PathNode;->mPathID:S

    invoke-virtual {v0}, Lcom/dchoc/idead/pathfinding/Pathfinder;->getPathID()I

    move-result v0

    if-ne v1, v0, :cond_0

    iget-boolean v0, p0, Lcom/dchoc/idead/pathfinding/PathNode;->mAccessible:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isClosed()Z
    .locals 1

    iget-boolean v0, p0, Lcom/dchoc/idead/pathfinding/PathNode;->mClosed:Z

    return v0
.end method

.method public isOccupied()Z
    .locals 1

    iget-boolean v0, p0, Lcom/dchoc/idead/pathfinding/PathNode;->mOccupied:Z

    return v0
.end method

.method public isOpen()Z
    .locals 1

    iget-boolean v0, p0, Lcom/dchoc/idead/pathfinding/PathNode;->mOpen:Z

    return v0
.end method

.method public setAccessible(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/dchoc/idead/pathfinding/PathNode;->mAccessible:Z

    return-void
.end method

.method public setClosed(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/dchoc/idead/pathfinding/PathNode;->mClosed:Z

    return-void
.end method

.method public setCost(SS)V
    .locals 0

    iput-short p1, p0, Lcom/dchoc/idead/pathfinding/PathNode;->mG:S

    iput-short p2, p0, Lcom/dchoc/idead/pathfinding/PathNode;->mH:S

    return-void
.end method

.method public setHeap(I)V
    .locals 0

    iput p1, p0, Lcom/dchoc/idead/pathfinding/PathNode;->mHeap:I

    return-void
.end method

.method public setOccupied(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/dchoc/idead/pathfinding/PathNode;->mOccupied:Z

    return-void
.end method

.method public setOpen(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/dchoc/idead/pathfinding/PathNode;->mOpen:Z

    return-void
.end method

.method public setParent(Lcom/dchoc/idead/pathfinding/PathNode;)V
    .locals 0

    iput-object p1, p0, Lcom/dchoc/idead/pathfinding/PathNode;->mParent:Lcom/dchoc/idead/pathfinding/PathNode;

    return-void
.end method

.method public setPathID(SZ)V
    .locals 3

    const/16 v2, 0x7fff

    const/4 v1, 0x0

    iget-short v0, p0, Lcom/dchoc/idead/pathfinding/PathNode;->mPathID:S

    if-eq v0, p1, :cond_0

    iput-short p1, p0, Lcom/dchoc/idead/pathfinding/PathNode;->mPathID:S

    if-nez p2, :cond_1

    iput-short v2, p0, Lcom/dchoc/idead/pathfinding/PathNode;->mH:S

    iput-short v2, p0, Lcom/dchoc/idead/pathfinding/PathNode;->mG:S

    const/4 v0, -0x1

    iput v0, p0, Lcom/dchoc/idead/pathfinding/PathNode;->mHeap:I

    iput-boolean v1, p0, Lcom/dchoc/idead/pathfinding/PathNode;->mClosed:Z

    iput-boolean v1, p0, Lcom/dchoc/idead/pathfinding/PathNode;->mOpen:Z

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/dchoc/idead/pathfinding/PathNode;->mParent:Lcom/dchoc/idead/pathfinding/PathNode;

    :cond_0
    :goto_0
    return-void

    :cond_1
    iput-boolean v1, p0, Lcom/dchoc/idead/pathfinding/PathNode;->mAccessible:Z

    goto :goto_0
.end method
