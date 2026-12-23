.class public Lcom/dchoc/collection/Quadtree;
.super Ljava/lang/Object;


# static fields
.field public static final INITIAL_QUERY_CAPACITY:I = 0x100


# instance fields
.field private mQuery:Ljava/util/Vector;

.field private mRoot:Lcom/dchoc/collection/QuadtreeNode;


# direct methods
.method public constructor <init>(FFFF)V
    .locals 7

    const/4 v1, 0x0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/dchoc/collection/QuadtreeNode;

    move-object v2, v1

    move v3, p1

    move v4, p2

    move v5, p3

    move v6, p4

    invoke-direct/range {v0 .. v6}, Lcom/dchoc/collection/QuadtreeNode;-><init>(Lcom/dchoc/collection/QuadtreeNode;Lcom/dchoc/collection/QuadtreeNode;FFFF)V

    iput-object v0, p0, Lcom/dchoc/collection/Quadtree;->mRoot:Lcom/dchoc/collection/QuadtreeNode;

    new-instance v0, Ljava/util/Vector;

    const/16 v1, 0x100

    invoke-direct {v0, v1}, Ljava/util/Vector;-><init>(I)V

    iput-object v0, p0, Lcom/dchoc/collection/Quadtree;->mQuery:Ljava/util/Vector;

    return-void
.end method


# virtual methods
.method public add(Lcom/dchoc/collection/QuadtreeObject;)V
    .locals 1

    invoke-interface {p1}, Lcom/dchoc/collection/QuadtreeObject;->getNode()Lcom/dchoc/collection/QuadtreeNode;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Lcom/dchoc/collection/QuadtreeNode;->removeObject(Lcom/dchoc/collection/QuadtreeObject;)V

    :cond_0
    iget-object v0, p0, Lcom/dchoc/collection/Quadtree;->mRoot:Lcom/dchoc/collection/QuadtreeNode;

    invoke-virtual {v0, p1}, Lcom/dchoc/collection/QuadtreeNode;->add(Lcom/dchoc/collection/QuadtreeObject;)V

    return-void
.end method

.method public doDraw(FF)V
    .locals 1

    iget-object v0, p0, Lcom/dchoc/collection/Quadtree;->mRoot:Lcom/dchoc/collection/QuadtreeNode;

    invoke-virtual {v0, p1, p2}, Lcom/dchoc/collection/QuadtreeNode;->doDraw(FF)V

    return-void
.end method

.method public query(FF)Ljava/util/Vector;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/collection/Quadtree;->mQuery:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->removeAllElements()V

    iget-object v0, p0, Lcom/dchoc/collection/Quadtree;->mQuery:Ljava/util/Vector;

    invoke-virtual {p0, p1, p2, v0}, Lcom/dchoc/collection/Quadtree;->query(FFLjava/util/Vector;)V

    iget-object v0, p0, Lcom/dchoc/collection/Quadtree;->mQuery:Ljava/util/Vector;

    return-object v0
.end method

.method public query(Lcom/dchoc/math/Rect2;)Ljava/util/Vector;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/collection/Quadtree;->mQuery:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->removeAllElements()V

    iget-object v0, p0, Lcom/dchoc/collection/Quadtree;->mQuery:Ljava/util/Vector;

    invoke-virtual {p0, p1, v0}, Lcom/dchoc/collection/Quadtree;->query(Lcom/dchoc/math/Rect2;Ljava/util/Vector;)V

    iget-object v0, p0, Lcom/dchoc/collection/Quadtree;->mQuery:Ljava/util/Vector;

    return-object v0
.end method

.method public query(FFLjava/util/Vector;)V
    .locals 1

    iget-object v0, p0, Lcom/dchoc/collection/Quadtree;->mRoot:Lcom/dchoc/collection/QuadtreeNode;

    invoke-virtual {v0, p1, p2, p3}, Lcom/dchoc/collection/QuadtreeNode;->query(FFLjava/util/Vector;)V

    return-void
.end method

.method public query(Lcom/dchoc/math/Rect2;Ljava/util/Vector;)V
    .locals 1

    iget-object v0, p0, Lcom/dchoc/collection/Quadtree;->mRoot:Lcom/dchoc/collection/QuadtreeNode;

    invoke-virtual {v0, p1, p2}, Lcom/dchoc/collection/QuadtreeNode;->query(Lcom/dchoc/math/Rect2;Ljava/util/Vector;)V

    return-void
.end method

.method public queryAll()Ljava/util/Vector;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/collection/Quadtree;->mQuery:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->removeAllElements()V

    iget-object v0, p0, Lcom/dchoc/collection/Quadtree;->mQuery:Ljava/util/Vector;

    invoke-virtual {p0, v0}, Lcom/dchoc/collection/Quadtree;->queryAll(Ljava/util/Vector;)V

    iget-object v0, p0, Lcom/dchoc/collection/Quadtree;->mQuery:Ljava/util/Vector;

    return-object v0
.end method

.method public queryAll(Ljava/util/Vector;)V
    .locals 1

    iget-object v0, p0, Lcom/dchoc/collection/Quadtree;->mRoot:Lcom/dchoc/collection/QuadtreeNode;

    invoke-virtual {v0, p1}, Lcom/dchoc/collection/QuadtreeNode;->getObjects(Ljava/util/Vector;)V

    return-void
.end method

.method public remove(Lcom/dchoc/collection/QuadtreeObject;)V
    .locals 1

    invoke-interface {p1}, Lcom/dchoc/collection/QuadtreeObject;->getNode()Lcom/dchoc/collection/QuadtreeNode;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Lcom/dchoc/collection/QuadtreeNode;->removeObject(Lcom/dchoc/collection/QuadtreeObject;)V

    :cond_0
    return-void
.end method

.method public removeAll()V
    .locals 1

    iget-object v0, p0, Lcom/dchoc/collection/Quadtree;->mRoot:Lcom/dchoc/collection/QuadtreeNode;

    invoke-virtual {v0}, Lcom/dchoc/collection/QuadtreeNode;->removeAllObjects()V

    return-void
.end method

.method public update(Lcom/dchoc/collection/QuadtreeObject;)V
    .locals 1

    invoke-interface {p1}, Lcom/dchoc/collection/QuadtreeObject;->getNode()Lcom/dchoc/collection/QuadtreeNode;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Lcom/dchoc/collection/QuadtreeNode;->updateObject(Lcom/dchoc/collection/QuadtreeObject;)V

    :cond_0
    return-void
.end method
