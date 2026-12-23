.class public final Lcom/dchoc/hud/HUDButtonWithOrangeLabel;
.super Lcom/dchoc/hud/HUDButton;


# instance fields
.field private mOrangeLabel:Lcom/dchoc/hud/HUDOrangeLabel;


# direct methods
.method public constructor <init>(IIIIB)V
    .locals 3

    const/4 v2, 0x0

    invoke-direct/range {p0 .. p5}, Lcom/dchoc/hud/HUDButton;-><init>(IIIIB)V

    new-instance v0, Lcom/dchoc/hud/HUDOrangeLabel;

    invoke-direct {v0, p0, v2}, Lcom/dchoc/hud/HUDOrangeLabel;-><init>(Lcom/dchoc/hud/HUDObject;Z)V

    iput-object v0, p0, Lcom/dchoc/hud/HUDButtonWithOrangeLabel;->mOrangeLabel:Lcom/dchoc/hud/HUDOrangeLabel;

    iget-object v0, p0, Lcom/dchoc/hud/HUDButtonWithOrangeLabel;->mOrangeLabel:Lcom/dchoc/hud/HUDOrangeLabel;

    const/4 v1, 0x5

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDOrangeLabel;->setMode(I)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDButtonWithOrangeLabel;->mOrangeLabel:Lcom/dchoc/hud/HUDOrangeLabel;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDOrangeLabel;->setVisible(Z)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDButtonWithOrangeLabel;->mOrangeLabel:Lcom/dchoc/hud/HUDOrangeLabel;

    iget-object v1, p0, Lcom/dchoc/hud/HUDButtonWithOrangeLabel;->mOrangeLabel:Lcom/dchoc/hud/HUDOrangeLabel;

    invoke-virtual {v1}, Lcom/dchoc/hud/HUDOrangeLabel;->getWidth()I

    move-result v1

    neg-int v1, v1

    invoke-virtual {p0}, Lcom/dchoc/hud/HUDButtonWithOrangeLabel;->getWidth()I

    move-result v2

    sub-int/2addr v1, v2

    invoke-virtual {p0}, Lcom/dchoc/hud/HUDButtonWithOrangeLabel;->getHeight()I

    move-result v2

    neg-int v2, v2

    div-int/lit8 v2, v2, 0x2

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/hud/HUDOrangeLabel;->setPosition(II)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDButtonWithOrangeLabel;->mOrangeLabel:Lcom/dchoc/hud/HUDOrangeLabel;

    invoke-virtual {v0, p0}, Lcom/dchoc/hud/HUDOrangeLabel;->setParent(Lcom/dchoc/hud/HUDObject;)V

    return-void
.end method


# virtual methods
.method public draw()V
    .locals 2

    invoke-super {p0}, Lcom/dchoc/hud/HUDButton;->draw()V

    iget-object v0, p0, Lcom/dchoc/hud/HUDButtonWithOrangeLabel;->mOrangeLabel:Lcom/dchoc/hud/HUDOrangeLabel;

    invoke-virtual {p0}, Lcom/dchoc/hud/HUDButtonWithOrangeLabel;->isPressed()Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDOrangeLabel;->setHighlighted(Z)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDButtonWithOrangeLabel;->mOrangeLabel:Lcom/dchoc/hud/HUDOrangeLabel;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDOrangeLabel;->draw()V

    iget-object v0, p0, Lcom/dchoc/hud/HUDButtonWithOrangeLabel;->mOrangeLabel:Lcom/dchoc/hud/HUDOrangeLabel;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDOrangeLabel;->drawDebug()V

    return-void
.end method

.method public isInside(II)Z
    .locals 1

    invoke-super {p0, p1, p2}, Lcom/dchoc/hud/HUDButton;->isInside(II)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/hud/HUDButtonWithOrangeLabel;->mOrangeLabel:Lcom/dchoc/hud/HUDOrangeLabel;

    invoke-virtual {v0, p1, p2}, Lcom/dchoc/hud/HUDOrangeLabel;->isInside(II)Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public logicUpdate(I)V
    .locals 1

    invoke-super {p0, p1}, Lcom/dchoc/hud/HUDButton;->logicUpdate(I)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDButtonWithOrangeLabel;->mOrangeLabel:Lcom/dchoc/hud/HUDOrangeLabel;

    invoke-virtual {v0, p1}, Lcom/dchoc/hud/HUDOrangeLabel;->logicUpdate(I)V

    return-void
.end method

.method public setOrangeLabelVisible(Z)V
    .locals 1

    iget-object v0, p0, Lcom/dchoc/hud/HUDButtonWithOrangeLabel;->mOrangeLabel:Lcom/dchoc/hud/HUDOrangeLabel;

    invoke-virtual {v0, p1}, Lcom/dchoc/hud/HUDOrangeLabel;->setVisible(Z)V

    return-void
.end method
