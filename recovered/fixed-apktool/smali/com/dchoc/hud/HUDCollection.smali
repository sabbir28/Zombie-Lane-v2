.class public Lcom/dchoc/hud/HUDCollection;
.super Lcom/dchoc/hud/HUDObject;


# static fields
.field public static final INITIAL_OBJECTS_CAPACITY:I = 0x6


# instance fields
.field mObjects:Ljava/util/Vector;


# direct methods
.method public constructor <init>()V
    .locals 2

    const/16 v0, 0xa

    invoke-direct {p0, v0}, Lcom/dchoc/hud/HUDObject;-><init>(B)V

    new-instance v0, Ljava/util/Vector;

    const/4 v1, 0x6

    invoke-direct {v0, v1}, Ljava/util/Vector;-><init>(I)V

    iput-object v0, p0, Lcom/dchoc/hud/HUDCollection;->mObjects:Ljava/util/Vector;

    return-void
.end method


# virtual methods
.method public addObject(Lcom/dchoc/hud/HUDObject;)V
    .locals 1

    iget-object v0, p0, Lcom/dchoc/hud/HUDCollection;->mObjects:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    invoke-virtual {p1, p0}, Lcom/dchoc/hud/HUDObject;->setParent(Lcom/dchoc/hud/HUDObject;)V

    return-void
.end method

.method public callback(I)V
    .locals 1

    iget-object v0, p0, Lcom/dchoc/hud/HUDCollection;->mParent:Lcom/dchoc/hud/HUDObject;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/hud/HUDCollection;->mParent:Lcom/dchoc/hud/HUDObject;

    invoke-virtual {v0, p1}, Lcom/dchoc/hud/HUDObject;->callback(I)V

    :cond_0
    return-void
.end method

.method public draw()V
    .locals 3

    invoke-virtual {p0}, Lcom/dchoc/hud/HUDCollection;->isVisible()Z

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    return-void

    :cond_1
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    iget-object v0, p0, Lcom/dchoc/hud/HUDCollection;->mObjects:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/hud/HUDCollection;->mObjects:Ljava/util/Vector;

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/hud/HUDObject;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDObject;->isVisible()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDObject;->draw()V

    :cond_2
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0
.end method

.method public freeImages()V
    .locals 2

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    iget-object v0, p0, Lcom/dchoc/hud/HUDCollection;->mObjects:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/hud/HUDCollection;->mObjects:Ljava/util/Vector;

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/hud/HUDObject;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDObject;->freeImages()V

    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0

    :cond_0
    return-void
.end method

.method public getObject(I)Lcom/dchoc/hud/HUDObject;
    .locals 4

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    iget-object v0, p0, Lcom/dchoc/hud/HUDCollection;->mObjects:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_1

    iget-object v0, p0, Lcom/dchoc/hud/HUDCollection;->mObjects:Ljava/util/Vector;

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/hud/HUDObject;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDObject;->getId()I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_0

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDObject;->getId()I

    move-result v2

    if-ne v2, p1, :cond_0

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

.method public getObjects()Ljava/util/Vector;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/hud/HUDCollection;->mObjects:Ljava/util/Vector;

    return-object v0
.end method

.method public logicUpdate(I)V
    .locals 2

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    iget-object v0, p0, Lcom/dchoc/hud/HUDCollection;->mObjects:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/hud/HUDCollection;->mObjects:Ljava/util/Vector;

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/hud/HUDObject;

    invoke-virtual {v0, p1}, Lcom/dchoc/hud/HUDObject;->logicUpdate(I)V

    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0

    :cond_0
    return-void
.end method

.method public pointerEvent(Lcom/dchoc/idead/touch/TouchEvent;)V
    .locals 3

    invoke-virtual {p0}, Lcom/dchoc/hud/HUDCollection;->isVisible()Z

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    return-void

    :cond_1
    iget-object v0, p0, Lcom/dchoc/hud/HUDCollection;->mObjects:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    move v1, v0

    :goto_0
    if-ltz v1, :cond_0

    iget-object v0, p0, Lcom/dchoc/hud/HUDCollection;->mObjects:Ljava/util/Vector;

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/hud/HUDObject;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDObject;->isVisible()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-virtual {v0, p1}, Lcom/dchoc/hud/HUDObject;->pointerEvent(Lcom/dchoc/idead/touch/TouchEvent;)V

    :cond_2
    invoke-virtual {p1}, Lcom/dchoc/idead/touch/TouchEvent;->isConsumed()Z

    move-result v0

    if-nez v0, :cond_0

    add-int/lit8 v0, v1, -0x1

    move v1, v0

    goto :goto_0
.end method

.method public removeObject(I)V
    .locals 4

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    iget-object v0, p0, Lcom/dchoc/hud/HUDCollection;->mObjects:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/hud/HUDCollection;->mObjects:Ljava/util/Vector;

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/hud/HUDObject;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDObject;->getId()I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_1

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDObject;->getId()I

    move-result v0

    if-ne v0, p1, :cond_1

    iget-object v0, p0, Lcom/dchoc/hud/HUDCollection;->mObjects:Ljava/util/Vector;

    invoke-virtual {v0, v1}, Ljava/util/Vector;->removeElementAt(I)V

    :cond_0
    return-void

    :cond_1
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0
.end method

.method public removeObject(Lcom/dchoc/hud/HUDObject;)V
    .locals 1

    iget-object v0, p0, Lcom/dchoc/hud/HUDCollection;->mObjects:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->removeElement(Ljava/lang/Object;)Z

    return-void
.end method

.method public removeObjects()V
    .locals 1

    iget-object v0, p0, Lcom/dchoc/hud/HUDCollection;->mObjects:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->removeAllElements()V

    return-void
.end method

.method public setAllVisible(Z)V
    .locals 2

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    iget-object v0, p0, Lcom/dchoc/hud/HUDCollection;->mObjects:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/hud/HUDCollection;->mObjects:Ljava/util/Vector;

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/hud/HUDObject;

    invoke-virtual {v0, p1}, Lcom/dchoc/hud/HUDObject;->setVisible(Z)V

    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0

    :cond_0
    return-void
.end method

.method public setObjectEnabled(IZ)V
    .locals 1

    invoke-virtual {p0, p1}, Lcom/dchoc/hud/HUDCollection;->getObject(I)Lcom/dchoc/hud/HUDObject;

    move-result-object v0

    check-cast v0, Lcom/dchoc/hud/HUDButton;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p2}, Lcom/dchoc/hud/HUDButton;->setEnabled(Z)V

    :cond_0
    return-void
.end method

.method public setObjectVisible(IZ)V
    .locals 1

    invoke-virtual {p0, p1}, Lcom/dchoc/hud/HUDCollection;->getObject(I)Lcom/dchoc/hud/HUDObject;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0, p2}, Lcom/dchoc/hud/HUDObject;->setVisible(Z)V

    :cond_0
    return-void
.end method
