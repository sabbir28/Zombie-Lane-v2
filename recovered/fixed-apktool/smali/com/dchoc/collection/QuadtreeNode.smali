.class public Lcom/dchoc/collection/QuadtreeNode;
.super Ljava/lang/Object;


# static fields
.field public static final DEFAULT_NODE_CAPACITY:I = 0x8

.field public static final MIN_NODE_HEIGHT:F = 96.0f

.field public static final MIN_NODE_WIDTH:F = 96.0f


# instance fields
.field private mArea:Lcom/dchoc/math/Rect2;

.field private mChilds:[Lcom/dchoc/collection/QuadtreeNode;

.field private mObjects:Ljava/util/Vector;

.field private mParent:Lcom/dchoc/collection/QuadtreeNode;

.field private mRoot:Lcom/dchoc/collection/QuadtreeNode;


# direct methods
.method public constructor <init>(Lcom/dchoc/collection/QuadtreeNode;Lcom/dchoc/collection/QuadtreeNode;FFFF)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dchoc/collection/QuadtreeNode;->mParent:Lcom/dchoc/collection/QuadtreeNode;

    if-nez p2, :cond_0

    iput-object p0, p0, Lcom/dchoc/collection/QuadtreeNode;->mRoot:Lcom/dchoc/collection/QuadtreeNode;

    :goto_0
    new-instance v0, Lcom/dchoc/math/Rect2;

    invoke-direct {v0, p3, p4, p5, p6}, Lcom/dchoc/math/Rect2;-><init>(FFFF)V

    iput-object v0, p0, Lcom/dchoc/collection/QuadtreeNode;->mArea:Lcom/dchoc/math/Rect2;

    new-instance v0, Ljava/util/Vector;

    const/16 v1, 0x8

    invoke-direct {v0, v1}, Ljava/util/Vector;-><init>(I)V

    iput-object v0, p0, Lcom/dchoc/collection/QuadtreeNode;->mObjects:Ljava/util/Vector;

    return-void

    :cond_0
    iput-object p2, p0, Lcom/dchoc/collection/QuadtreeNode;->mRoot:Lcom/dchoc/collection/QuadtreeNode;

    goto :goto_0
.end method

.method private createChilds()V
    .locals 9

    const/high16 v2, 0x42c00000    # 96.0f

    const/high16 v1, 0x40000000    # 2.0f

    iget-object v0, p0, Lcom/dchoc/collection/QuadtreeNode;->mArea:Lcom/dchoc/math/Rect2;

    invoke-virtual {v0}, Lcom/dchoc/math/Rect2;->getWidth()F

    move-result v0

    div-float v5, v0, v1

    iget-object v0, p0, Lcom/dchoc/collection/QuadtreeNode;->mArea:Lcom/dchoc/math/Rect2;

    invoke-virtual {v0}, Lcom/dchoc/math/Rect2;->getHeight()F

    move-result v0

    div-float v6, v0, v1

    cmpg-float v0, v5, v2

    if-ltz v0, :cond_0

    cmpg-float v0, v6, v2

    if-gez v0, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    const/4 v0, 0x4

    new-array v0, v0, [Lcom/dchoc/collection/QuadtreeNode;

    iput-object v0, p0, Lcom/dchoc/collection/QuadtreeNode;->mChilds:[Lcom/dchoc/collection/QuadtreeNode;

    iget-object v7, p0, Lcom/dchoc/collection/QuadtreeNode;->mChilds:[Lcom/dchoc/collection/QuadtreeNode;

    const/4 v8, 0x0

    new-instance v0, Lcom/dchoc/collection/QuadtreeNode;

    iget-object v2, p0, Lcom/dchoc/collection/QuadtreeNode;->mRoot:Lcom/dchoc/collection/QuadtreeNode;

    iget-object v1, p0, Lcom/dchoc/collection/QuadtreeNode;->mArea:Lcom/dchoc/math/Rect2;

    invoke-virtual {v1}, Lcom/dchoc/math/Rect2;->getX()F

    move-result v3

    iget-object v1, p0, Lcom/dchoc/collection/QuadtreeNode;->mArea:Lcom/dchoc/math/Rect2;

    invoke-virtual {v1}, Lcom/dchoc/math/Rect2;->getY()F

    move-result v4

    move-object v1, p0

    invoke-direct/range {v0 .. v6}, Lcom/dchoc/collection/QuadtreeNode;-><init>(Lcom/dchoc/collection/QuadtreeNode;Lcom/dchoc/collection/QuadtreeNode;FFFF)V

    aput-object v0, v7, v8

    iget-object v7, p0, Lcom/dchoc/collection/QuadtreeNode;->mChilds:[Lcom/dchoc/collection/QuadtreeNode;

    const/4 v8, 0x1

    new-instance v0, Lcom/dchoc/collection/QuadtreeNode;

    iget-object v2, p0, Lcom/dchoc/collection/QuadtreeNode;->mRoot:Lcom/dchoc/collection/QuadtreeNode;

    iget-object v1, p0, Lcom/dchoc/collection/QuadtreeNode;->mArea:Lcom/dchoc/math/Rect2;

    invoke-virtual {v1}, Lcom/dchoc/math/Rect2;->getX()F

    move-result v1

    add-float v3, v1, v5

    iget-object v1, p0, Lcom/dchoc/collection/QuadtreeNode;->mArea:Lcom/dchoc/math/Rect2;

    invoke-virtual {v1}, Lcom/dchoc/math/Rect2;->getY()F

    move-result v4

    move-object v1, p0

    invoke-direct/range {v0 .. v6}, Lcom/dchoc/collection/QuadtreeNode;-><init>(Lcom/dchoc/collection/QuadtreeNode;Lcom/dchoc/collection/QuadtreeNode;FFFF)V

    aput-object v0, v7, v8

    iget-object v7, p0, Lcom/dchoc/collection/QuadtreeNode;->mChilds:[Lcom/dchoc/collection/QuadtreeNode;

    const/4 v8, 0x2

    new-instance v0, Lcom/dchoc/collection/QuadtreeNode;

    iget-object v2, p0, Lcom/dchoc/collection/QuadtreeNode;->mRoot:Lcom/dchoc/collection/QuadtreeNode;

    iget-object v1, p0, Lcom/dchoc/collection/QuadtreeNode;->mArea:Lcom/dchoc/math/Rect2;

    invoke-virtual {v1}, Lcom/dchoc/math/Rect2;->getX()F

    move-result v3

    iget-object v1, p0, Lcom/dchoc/collection/QuadtreeNode;->mArea:Lcom/dchoc/math/Rect2;

    invoke-virtual {v1}, Lcom/dchoc/math/Rect2;->getY()F

    move-result v1

    add-float v4, v1, v6

    move-object v1, p0

    invoke-direct/range {v0 .. v6}, Lcom/dchoc/collection/QuadtreeNode;-><init>(Lcom/dchoc/collection/QuadtreeNode;Lcom/dchoc/collection/QuadtreeNode;FFFF)V

    aput-object v0, v7, v8

    iget-object v7, p0, Lcom/dchoc/collection/QuadtreeNode;->mChilds:[Lcom/dchoc/collection/QuadtreeNode;

    const/4 v8, 0x3

    new-instance v0, Lcom/dchoc/collection/QuadtreeNode;

    iget-object v2, p0, Lcom/dchoc/collection/QuadtreeNode;->mRoot:Lcom/dchoc/collection/QuadtreeNode;

    iget-object v1, p0, Lcom/dchoc/collection/QuadtreeNode;->mArea:Lcom/dchoc/math/Rect2;

    invoke-virtual {v1}, Lcom/dchoc/math/Rect2;->getX()F

    move-result v1

    add-float v3, v1, v5

    iget-object v1, p0, Lcom/dchoc/collection/QuadtreeNode;->mArea:Lcom/dchoc/math/Rect2;

    invoke-virtual {v1}, Lcom/dchoc/math/Rect2;->getY()F

    move-result v1

    add-float v4, v1, v6

    move-object v1, p0

    invoke-direct/range {v0 .. v6}, Lcom/dchoc/collection/QuadtreeNode;-><init>(Lcom/dchoc/collection/QuadtreeNode;Lcom/dchoc/collection/QuadtreeNode;FFFF)V

    aput-object v0, v7, v8

    goto :goto_0
.end method


# virtual methods
.method public add(Lcom/dchoc/collection/QuadtreeObject;)V
    .locals 6

    if-nez p1, :cond_0

    :goto_0
    return-void

    :cond_0
    invoke-interface {p1}, Lcom/dchoc/collection/QuadtreeObject;->getBoundsX()F

    move-result v1

    invoke-interface {p1}, Lcom/dchoc/collection/QuadtreeObject;->getBoundsY()F

    move-result v2

    invoke-interface {p1}, Lcom/dchoc/collection/QuadtreeObject;->getBoundsWidth()F

    move-result v3

    invoke-interface {p1}, Lcom/dchoc/collection/QuadtreeObject;->getBoundsHeight()F

    move-result v4

    iget-object v0, p0, Lcom/dchoc/collection/QuadtreeNode;->mParent:Lcom/dchoc/collection/QuadtreeNode;

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/dchoc/collection/QuadtreeNode;->mArea:Lcom/dchoc/math/Rect2;

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/dchoc/math/Rect2;->isInside(FFFF)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0, p1}, Lcom/dchoc/collection/QuadtreeNode;->addObject(Lcom/dchoc/collection/QuadtreeObject;)V

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/dchoc/collection/QuadtreeNode;->mChilds:[Lcom/dchoc/collection/QuadtreeNode;

    if-nez v0, :cond_2

    invoke-direct {p0}, Lcom/dchoc/collection/QuadtreeNode;->createChilds()V

    :cond_2
    iget-object v0, p0, Lcom/dchoc/collection/QuadtreeNode;->mChilds:[Lcom/dchoc/collection/QuadtreeNode;

    if-eqz v0, :cond_4

    const/4 v0, 0x0

    :goto_1
    iget-object v5, p0, Lcom/dchoc/collection/QuadtreeNode;->mChilds:[Lcom/dchoc/collection/QuadtreeNode;

    array-length v5, v5

    if-ge v0, v5, :cond_4

    iget-object v5, p0, Lcom/dchoc/collection/QuadtreeNode;->mChilds:[Lcom/dchoc/collection/QuadtreeNode;

    aget-object v5, v5, v0

    iget-object v5, v5, Lcom/dchoc/collection/QuadtreeNode;->mArea:Lcom/dchoc/math/Rect2;

    invoke-virtual {v5, v1, v2, v3, v4}, Lcom/dchoc/math/Rect2;->isInside(FFFF)Z

    move-result v5

    if-eqz v5, :cond_3

    iget-object v1, p0, Lcom/dchoc/collection/QuadtreeNode;->mChilds:[Lcom/dchoc/collection/QuadtreeNode;

    aget-object v0, v1, v0

    invoke-virtual {v0, p1}, Lcom/dchoc/collection/QuadtreeNode;->add(Lcom/dchoc/collection/QuadtreeObject;)V

    goto :goto_0

    :cond_3
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_4
    invoke-virtual {p0, p1}, Lcom/dchoc/collection/QuadtreeNode;->addObject(Lcom/dchoc/collection/QuadtreeObject;)V

    goto :goto_0
.end method

.method public addObject(Lcom/dchoc/collection/QuadtreeObject;)V
    .locals 1

    if-nez p1, :cond_0

    :goto_0
    return-void

    :cond_0
    iget-object v0, p0, Lcom/dchoc/collection/QuadtreeNode;->mObjects:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/dchoc/collection/QuadtreeNode;->mObjects:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-interface {p1, p0, v0}, Lcom/dchoc/collection/QuadtreeObject;->setNode(Lcom/dchoc/collection/QuadtreeNode;I)V

    goto :goto_0
.end method

.method public doDraw(FF)V
    .locals 6

    const/4 v2, 0x0

    const/high16 v0, 0xff0000

    invoke-static {v0}, Lcom/dchoc/opengl/OGL;->setColorRGB(I)V

    iget-object v0, p0, Lcom/dchoc/collection/QuadtreeNode;->mArea:Lcom/dchoc/math/Rect2;

    invoke-virtual {v0}, Lcom/dchoc/math/Rect2;->getX()F

    move-result v0

    add-float/2addr v0, p1

    float-to-int v0, v0

    iget-object v1, p0, Lcom/dchoc/collection/QuadtreeNode;->mArea:Lcom/dchoc/math/Rect2;

    invoke-virtual {v1}, Lcom/dchoc/math/Rect2;->getY()F

    move-result v1

    add-float/2addr v1, p2

    float-to-int v1, v1

    iget-object v3, p0, Lcom/dchoc/collection/QuadtreeNode;->mArea:Lcom/dchoc/math/Rect2;

    invoke-virtual {v3}, Lcom/dchoc/math/Rect2;->getWidth()F

    move-result v3

    float-to-int v3, v3

    iget-object v4, p0, Lcom/dchoc/collection/QuadtreeNode;->mArea:Lcom/dchoc/math/Rect2;

    invoke-virtual {v4}, Lcom/dchoc/math/Rect2;->getHeight()F

    move-result v4

    float-to-int v4, v4

    invoke-static {v0, v1, v3, v4}, Lcom/dchoc/opengl/OGL;->drawRect(IIII)V

    const/16 v0, 0xff

    invoke-static {v0}, Lcom/dchoc/opengl/OGL;->setColorRGB(I)V

    move v1, v2

    :goto_0
    iget-object v0, p0, Lcom/dchoc/collection/QuadtreeNode;->mObjects:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/collection/QuadtreeNode;->mObjects:Ljava/util/Vector;

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/collection/QuadtreeObject;

    invoke-interface {v0}, Lcom/dchoc/collection/QuadtreeObject;->getBoundsX()F

    move-result v3

    add-float/2addr v3, p1

    float-to-int v3, v3

    invoke-interface {v0}, Lcom/dchoc/collection/QuadtreeObject;->getBoundsY()F

    move-result v4

    add-float/2addr v4, p2

    float-to-int v4, v4

    invoke-interface {v0}, Lcom/dchoc/collection/QuadtreeObject;->getBoundsWidth()F

    move-result v5

    float-to-int v5, v5

    invoke-interface {v0}, Lcom/dchoc/collection/QuadtreeObject;->getBoundsHeight()F

    move-result v0

    float-to-int v0, v0

    invoke-static {v3, v4, v5, v0}, Lcom/dchoc/opengl/OGL;->drawRect(IIII)V

    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/dchoc/collection/QuadtreeNode;->mChilds:[Lcom/dchoc/collection/QuadtreeNode;

    if-eqz v0, :cond_1

    :goto_1
    iget-object v0, p0, Lcom/dchoc/collection/QuadtreeNode;->mChilds:[Lcom/dchoc/collection/QuadtreeNode;

    array-length v0, v0

    if-ge v2, v0, :cond_1

    iget-object v0, p0, Lcom/dchoc/collection/QuadtreeNode;->mChilds:[Lcom/dchoc/collection/QuadtreeNode;

    aget-object v0, v0, v2

    invoke-virtual {v0, p1, p2}, Lcom/dchoc/collection/QuadtreeNode;->doDraw(FF)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_1
    return-void
.end method

.method public getObjects(Lcom/dchoc/collection/BinaryHeap;)V
    .locals 3

    const/4 v1, 0x0

    iget-object v0, p0, Lcom/dchoc/collection/QuadtreeNode;->mChilds:[Lcom/dchoc/collection/QuadtreeNode;

    if-eqz v0, :cond_0

    move v0, v1

    :goto_0
    iget-object v2, p0, Lcom/dchoc/collection/QuadtreeNode;->mChilds:[Lcom/dchoc/collection/QuadtreeNode;

    array-length v2, v2

    if-ge v0, v2, :cond_0

    iget-object v2, p0, Lcom/dchoc/collection/QuadtreeNode;->mChilds:[Lcom/dchoc/collection/QuadtreeNode;

    aget-object v2, v2, v0

    invoke-virtual {v2, p1}, Lcom/dchoc/collection/QuadtreeNode;->getObjects(Lcom/dchoc/collection/BinaryHeap;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    :goto_1
    iget-object v0, p0, Lcom/dchoc/collection/QuadtreeNode;->mObjects:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_1

    iget-object v0, p0, Lcom/dchoc/collection/QuadtreeNode;->mObjects:Ljava/util/Vector;

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/collection/BinaryHeapObject;

    invoke-virtual {p1, v0}, Lcom/dchoc/collection/BinaryHeap;->add(Lcom/dchoc/collection/BinaryHeapObject;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_1
    return-void
.end method

.method public getObjects(Ljava/util/Vector;)V
    .locals 3

    const/4 v1, 0x0

    iget-object v0, p0, Lcom/dchoc/collection/QuadtreeNode;->mChilds:[Lcom/dchoc/collection/QuadtreeNode;

    if-eqz v0, :cond_0

    move v0, v1

    :goto_0
    iget-object v2, p0, Lcom/dchoc/collection/QuadtreeNode;->mChilds:[Lcom/dchoc/collection/QuadtreeNode;

    array-length v2, v2

    if-ge v0, v2, :cond_0

    iget-object v2, p0, Lcom/dchoc/collection/QuadtreeNode;->mChilds:[Lcom/dchoc/collection/QuadtreeNode;

    aget-object v2, v2, v0

    invoke-virtual {v2, p1}, Lcom/dchoc/collection/QuadtreeNode;->getObjects(Ljava/util/Vector;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    :goto_1
    iget-object v0, p0, Lcom/dchoc/collection/QuadtreeNode;->mObjects:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_1

    iget-object v0, p0, Lcom/dchoc/collection/QuadtreeNode;->mObjects:Ljava/util/Vector;

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_1
    return-void
.end method

.method public isEmpty()Z
    .locals 1

    invoke-virtual {p0}, Lcom/dchoc/collection/QuadtreeNode;->size()I

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isRoot()Z
    .locals 1

    iget-object v0, p0, Lcom/dchoc/collection/QuadtreeNode;->mParent:Lcom/dchoc/collection/QuadtreeNode;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public query(FFLjava/util/Vector;)V
    .locals 9

    const/4 v8, 0x0

    iget-object v0, p0, Lcom/dchoc/collection/QuadtreeNode;->mObjects:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/dchoc/collection/QuadtreeNode;->mChilds:[Lcom/dchoc/collection/QuadtreeNode;

    if-nez v0, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    move v7, v8

    :goto_1
    iget-object v0, p0, Lcom/dchoc/collection/QuadtreeNode;->mObjects:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v7, v0, :cond_3

    iget-object v0, p0, Lcom/dchoc/collection/QuadtreeNode;->mObjects:Ljava/util/Vector;

    invoke-virtual {v0, v7}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    move-object v6, v0

    check-cast v6, Lcom/dchoc/collection/QuadtreeObject;

    invoke-interface {v6}, Lcom/dchoc/collection/QuadtreeObject;->getBoundsX()F

    move-result v2

    invoke-interface {v6}, Lcom/dchoc/collection/QuadtreeObject;->getBoundsY()F

    move-result v3

    invoke-interface {v6}, Lcom/dchoc/collection/QuadtreeObject;->getBoundsWidth()F

    move-result v4

    invoke-interface {v6}, Lcom/dchoc/collection/QuadtreeObject;->getBoundsHeight()F

    move-result v5

    move v0, p1

    move v1, p2

    invoke-static/range {v0 .. v5}, Lcom/dchoc/math/Rect2;->isPointInside(FFFFFF)Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual {p3, v6}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    :cond_2
    add-int/lit8 v0, v7, 0x1

    move v7, v0

    goto :goto_1

    :cond_3
    iget-object v0, p0, Lcom/dchoc/collection/QuadtreeNode;->mChilds:[Lcom/dchoc/collection/QuadtreeNode;

    if-eqz v0, :cond_0

    :goto_2
    iget-object v0, p0, Lcom/dchoc/collection/QuadtreeNode;->mChilds:[Lcom/dchoc/collection/QuadtreeNode;

    array-length v0, v0

    if-ge v8, v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/collection/QuadtreeNode;->mChilds:[Lcom/dchoc/collection/QuadtreeNode;

    aget-object v0, v0, v8

    invoke-virtual {v0}, Lcom/dchoc/collection/QuadtreeNode;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_5

    :cond_4
    add-int/lit8 v8, v8, 0x1

    goto :goto_2

    :cond_5
    iget-object v1, v0, Lcom/dchoc/collection/QuadtreeNode;->mArea:Lcom/dchoc/math/Rect2;

    invoke-virtual {v1, p1, p2}, Lcom/dchoc/math/Rect2;->isInside(FF)Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-virtual {v0, p1, p2, p3}, Lcom/dchoc/collection/QuadtreeNode;->query(FFLjava/util/Vector;)V

    goto :goto_0
.end method

.method public query(Lcom/dchoc/math/Rect2;Lcom/dchoc/collection/BinaryHeap;)V
    .locals 7

    const/4 v2, 0x0

    iget-object v0, p0, Lcom/dchoc/collection/QuadtreeNode;->mObjects:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/dchoc/collection/QuadtreeNode;->mChilds:[Lcom/dchoc/collection/QuadtreeNode;

    if-nez v0, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    move v1, v2

    :goto_1
    iget-object v0, p0, Lcom/dchoc/collection/QuadtreeNode;->mObjects:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_3

    iget-object v0, p0, Lcom/dchoc/collection/QuadtreeNode;->mObjects:Ljava/util/Vector;

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/collection/QuadtreeObject;

    invoke-interface {v0}, Lcom/dchoc/collection/QuadtreeObject;->getBoundsX()F

    move-result v3

    invoke-interface {v0}, Lcom/dchoc/collection/QuadtreeObject;->getBoundsY()F

    move-result v4

    invoke-interface {v0}, Lcom/dchoc/collection/QuadtreeObject;->getBoundsWidth()F

    move-result v5

    invoke-interface {v0}, Lcom/dchoc/collection/QuadtreeObject;->getBoundsHeight()F

    move-result v6

    invoke-virtual {p1, v3, v4, v5, v6}, Lcom/dchoc/math/Rect2;->isIntersecting(FFFF)Z

    move-result v3

    if-eqz v3, :cond_2

    check-cast v0, Lcom/dchoc/collection/BinaryHeapObject;

    invoke-virtual {p2, v0}, Lcom/dchoc/collection/BinaryHeap;->add(Lcom/dchoc/collection/BinaryHeapObject;)V

    :cond_2
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_1

    :cond_3
    iget-object v0, p0, Lcom/dchoc/collection/QuadtreeNode;->mChilds:[Lcom/dchoc/collection/QuadtreeNode;

    if-eqz v0, :cond_0

    :goto_2
    iget-object v0, p0, Lcom/dchoc/collection/QuadtreeNode;->mChilds:[Lcom/dchoc/collection/QuadtreeNode;

    array-length v0, v0

    if-ge v2, v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/collection/QuadtreeNode;->mChilds:[Lcom/dchoc/collection/QuadtreeNode;

    aget-object v0, v0, v2

    invoke-virtual {v0}, Lcom/dchoc/collection/QuadtreeNode;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_5

    :cond_4
    :goto_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    :cond_5
    iget-object v1, v0, Lcom/dchoc/collection/QuadtreeNode;->mArea:Lcom/dchoc/math/Rect2;

    invoke-virtual {v1, p1}, Lcom/dchoc/math/Rect2;->isInside(Lcom/dchoc/math/Rect2;)Z

    move-result v1

    if-eqz v1, :cond_6

    invoke-virtual {v0, p1, p2}, Lcom/dchoc/collection/QuadtreeNode;->query(Lcom/dchoc/math/Rect2;Lcom/dchoc/collection/BinaryHeap;)V

    goto :goto_0

    :cond_6
    iget-object v1, v0, Lcom/dchoc/collection/QuadtreeNode;->mArea:Lcom/dchoc/math/Rect2;

    invoke-virtual {p1, v1}, Lcom/dchoc/math/Rect2;->isInside(Lcom/dchoc/math/Rect2;)Z

    move-result v1

    if-eqz v1, :cond_7

    invoke-virtual {v0, p2}, Lcom/dchoc/collection/QuadtreeNode;->getObjects(Lcom/dchoc/collection/BinaryHeap;)V

    goto :goto_3

    :cond_7
    iget-object v1, v0, Lcom/dchoc/collection/QuadtreeNode;->mArea:Lcom/dchoc/math/Rect2;

    invoke-virtual {v1, p1}, Lcom/dchoc/math/Rect2;->isIntersecting(Lcom/dchoc/math/Rect2;)Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-virtual {v0, p1, p2}, Lcom/dchoc/collection/QuadtreeNode;->query(Lcom/dchoc/math/Rect2;Lcom/dchoc/collection/BinaryHeap;)V

    goto :goto_3
.end method

.method public query(Lcom/dchoc/math/Rect2;Ljava/util/Vector;)V
    .locals 7

    const/4 v2, 0x0

    iget-object v0, p0, Lcom/dchoc/collection/QuadtreeNode;->mObjects:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/dchoc/collection/QuadtreeNode;->mChilds:[Lcom/dchoc/collection/QuadtreeNode;

    if-nez v0, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    move v1, v2

    :goto_1
    iget-object v0, p0, Lcom/dchoc/collection/QuadtreeNode;->mObjects:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_3

    iget-object v0, p0, Lcom/dchoc/collection/QuadtreeNode;->mObjects:Ljava/util/Vector;

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/collection/QuadtreeObject;

    invoke-interface {v0}, Lcom/dchoc/collection/QuadtreeObject;->getBoundsX()F

    move-result v3

    invoke-interface {v0}, Lcom/dchoc/collection/QuadtreeObject;->getBoundsY()F

    move-result v4

    invoke-interface {v0}, Lcom/dchoc/collection/QuadtreeObject;->getBoundsWidth()F

    move-result v5

    invoke-interface {v0}, Lcom/dchoc/collection/QuadtreeObject;->getBoundsHeight()F

    move-result v6

    invoke-virtual {p1, v3, v4, v5, v6}, Lcom/dchoc/math/Rect2;->isIntersecting(FFFF)Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-virtual {p2, v0}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    :cond_2
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_1

    :cond_3
    iget-object v0, p0, Lcom/dchoc/collection/QuadtreeNode;->mChilds:[Lcom/dchoc/collection/QuadtreeNode;

    if-eqz v0, :cond_0

    :goto_2
    iget-object v0, p0, Lcom/dchoc/collection/QuadtreeNode;->mChilds:[Lcom/dchoc/collection/QuadtreeNode;

    array-length v0, v0

    if-ge v2, v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/collection/QuadtreeNode;->mChilds:[Lcom/dchoc/collection/QuadtreeNode;

    aget-object v0, v0, v2

    invoke-virtual {v0}, Lcom/dchoc/collection/QuadtreeNode;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_5

    :cond_4
    :goto_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    :cond_5
    iget-object v1, v0, Lcom/dchoc/collection/QuadtreeNode;->mArea:Lcom/dchoc/math/Rect2;

    invoke-virtual {v1, p1}, Lcom/dchoc/math/Rect2;->isInside(Lcom/dchoc/math/Rect2;)Z

    move-result v1

    if-eqz v1, :cond_6

    invoke-virtual {v0, p1, p2}, Lcom/dchoc/collection/QuadtreeNode;->query(Lcom/dchoc/math/Rect2;Ljava/util/Vector;)V

    goto :goto_0

    :cond_6
    iget-object v1, v0, Lcom/dchoc/collection/QuadtreeNode;->mArea:Lcom/dchoc/math/Rect2;

    invoke-virtual {p1, v1}, Lcom/dchoc/math/Rect2;->isInside(Lcom/dchoc/math/Rect2;)Z

    move-result v1

    if-eqz v1, :cond_7

    invoke-virtual {v0, p2}, Lcom/dchoc/collection/QuadtreeNode;->getObjects(Ljava/util/Vector;)V

    goto :goto_3

    :cond_7
    iget-object v1, v0, Lcom/dchoc/collection/QuadtreeNode;->mArea:Lcom/dchoc/math/Rect2;

    invoke-virtual {v1, p1}, Lcom/dchoc/math/Rect2;->isIntersecting(Lcom/dchoc/math/Rect2;)Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-virtual {v0, p1, p2}, Lcom/dchoc/collection/QuadtreeNode;->query(Lcom/dchoc/math/Rect2;Ljava/util/Vector;)V

    goto :goto_3
.end method

.method public removeAllObjects()V
    .locals 5

    const/4 v2, 0x0

    move v1, v2

    :goto_0
    iget-object v0, p0, Lcom/dchoc/collection/QuadtreeNode;->mObjects:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/collection/QuadtreeNode;->mObjects:Ljava/util/Vector;

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/collection/QuadtreeObject;

    const/4 v3, 0x0

    const/4 v4, -0x1

    invoke-interface {v0, v3, v4}, Lcom/dchoc/collection/QuadtreeObject;->setNode(Lcom/dchoc/collection/QuadtreeNode;I)V

    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/dchoc/collection/QuadtreeNode;->mObjects:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->removeAllElements()V

    iget-object v0, p0, Lcom/dchoc/collection/QuadtreeNode;->mChilds:[Lcom/dchoc/collection/QuadtreeNode;

    if-eqz v0, :cond_1

    :goto_1
    iget-object v0, p0, Lcom/dchoc/collection/QuadtreeNode;->mChilds:[Lcom/dchoc/collection/QuadtreeNode;

    array-length v0, v0

    if-ge v2, v0, :cond_1

    iget-object v0, p0, Lcom/dchoc/collection/QuadtreeNode;->mChilds:[Lcom/dchoc/collection/QuadtreeNode;

    aget-object v0, v0, v2

    invoke-virtual {v0}, Lcom/dchoc/collection/QuadtreeNode;->removeAllObjects()V

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_1
    return-void
.end method

.method public removeObject(Lcom/dchoc/collection/QuadtreeObject;)V
    .locals 4

    const/4 v3, -0x1

    if-nez p1, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    iget-object v0, p0, Lcom/dchoc/collection/QuadtreeNode;->mObjects:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-interface {p1}, Lcom/dchoc/collection/QuadtreeObject;->getIndex()I

    move-result v1

    if-eq v1, v3, :cond_0

    iget-object v0, p0, Lcom/dchoc/collection/QuadtreeNode;->mObjects:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    if-eq v1, v0, :cond_2

    iget-object v0, p0, Lcom/dchoc/collection/QuadtreeNode;->mObjects:Ljava/util/Vector;

    iget-object v2, p0, Lcom/dchoc/collection/QuadtreeNode;->mObjects:Ljava/util/Vector;

    invoke-virtual {v2}, Ljava/util/Vector;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    invoke-virtual {v0, v2}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/collection/QuadtreeObject;

    iget-object v2, p0, Lcom/dchoc/collection/QuadtreeNode;->mObjects:Ljava/util/Vector;

    invoke-virtual {v2, v0, v1}, Ljava/util/Vector;->setElementAt(Ljava/lang/Object;I)V

    invoke-interface {v0, p0, v1}, Lcom/dchoc/collection/QuadtreeObject;->setNode(Lcom/dchoc/collection/QuadtreeNode;I)V

    :cond_2
    iget-object v0, p0, Lcom/dchoc/collection/QuadtreeNode;->mObjects:Ljava/util/Vector;

    iget-object v1, p0, Lcom/dchoc/collection/QuadtreeNode;->mObjects:Ljava/util/Vector;

    invoke-virtual {v1}, Ljava/util/Vector;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v0, v1}, Ljava/util/Vector;->removeElementAt(I)V

    const/4 v0, 0x0

    invoke-interface {p1, v0, v3}, Lcom/dchoc/collection/QuadtreeObject;->setNode(Lcom/dchoc/collection/QuadtreeNode;I)V

    goto :goto_0
.end method

.method public size()I
    .locals 3

    iget-object v0, p0, Lcom/dchoc/collection/QuadtreeNode;->mObjects:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v1

    iget-object v0, p0, Lcom/dchoc/collection/QuadtreeNode;->mChilds:[Lcom/dchoc/collection/QuadtreeNode;

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    :goto_0
    iget-object v2, p0, Lcom/dchoc/collection/QuadtreeNode;->mChilds:[Lcom/dchoc/collection/QuadtreeNode;

    array-length v2, v2

    if-ge v0, v2, :cond_0

    iget-object v2, p0, Lcom/dchoc/collection/QuadtreeNode;->mChilds:[Lcom/dchoc/collection/QuadtreeNode;

    aget-object v2, v2, v0

    invoke-virtual {v2}, Lcom/dchoc/collection/QuadtreeNode;->size()I

    move-result v2

    add-int/2addr v1, v2

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return v1
.end method

.method public updateObject(Lcom/dchoc/collection/QuadtreeObject;)V
    .locals 6

    if-nez p1, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    invoke-interface {p1}, Lcom/dchoc/collection/QuadtreeObject;->getBoundsX()F

    move-result v1

    invoke-interface {p1}, Lcom/dchoc/collection/QuadtreeObject;->getBoundsY()F

    move-result v2

    invoke-interface {p1}, Lcom/dchoc/collection/QuadtreeObject;->getBoundsWidth()F

    move-result v3

    invoke-interface {p1}, Lcom/dchoc/collection/QuadtreeObject;->getBoundsHeight()F

    move-result v4

    iget-object v0, p0, Lcom/dchoc/collection/QuadtreeNode;->mArea:Lcom/dchoc/math/Rect2;

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/dchoc/math/Rect2;->isInside(FFFF)Z

    move-result v0

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/dchoc/collection/QuadtreeNode;->mChilds:[Lcom/dchoc/collection/QuadtreeNode;

    if-nez v0, :cond_2

    invoke-direct {p0}, Lcom/dchoc/collection/QuadtreeNode;->createChilds()V

    :cond_2
    iget-object v0, p0, Lcom/dchoc/collection/QuadtreeNode;->mChilds:[Lcom/dchoc/collection/QuadtreeNode;

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    :goto_1
    iget-object v5, p0, Lcom/dchoc/collection/QuadtreeNode;->mChilds:[Lcom/dchoc/collection/QuadtreeNode;

    array-length v5, v5

    if-ge v0, v5, :cond_0

    iget-object v5, p0, Lcom/dchoc/collection/QuadtreeNode;->mChilds:[Lcom/dchoc/collection/QuadtreeNode;

    aget-object v5, v5, v0

    iget-object v5, v5, Lcom/dchoc/collection/QuadtreeNode;->mArea:Lcom/dchoc/math/Rect2;

    invoke-virtual {v5, v1, v2, v3, v4}, Lcom/dchoc/math/Rect2;->isInside(FFFF)Z

    move-result v5

    if-eqz v5, :cond_3

    invoke-virtual {p0, p1}, Lcom/dchoc/collection/QuadtreeNode;->removeObject(Lcom/dchoc/collection/QuadtreeObject;)V

    iget-object v1, p0, Lcom/dchoc/collection/QuadtreeNode;->mChilds:[Lcom/dchoc/collection/QuadtreeNode;

    aget-object v0, v1, v0

    invoke-virtual {v0, p1}, Lcom/dchoc/collection/QuadtreeNode;->add(Lcom/dchoc/collection/QuadtreeObject;)V

    goto :goto_0

    :cond_3
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_4
    iget-object v0, p0, Lcom/dchoc/collection/QuadtreeNode;->mParent:Lcom/dchoc/collection/QuadtreeNode;

    if-eqz v0, :cond_0

    invoke-virtual {p0, p1}, Lcom/dchoc/collection/QuadtreeNode;->removeObject(Lcom/dchoc/collection/QuadtreeObject;)V

    iget-object v0, p0, Lcom/dchoc/collection/QuadtreeNode;->mRoot:Lcom/dchoc/collection/QuadtreeNode;

    invoke-virtual {v0, p1}, Lcom/dchoc/collection/QuadtreeNode;->add(Lcom/dchoc/collection/QuadtreeObject;)V

    goto :goto_0
.end method
