.class public Lcom/dchoc/windows/WindowTraveling;
.super Lcom/dchoc/windows/Window;


# instance fields
.field private mLoad:Z

.field private mNeighbor:Lcom/dchoc/idead/player/NeighborProfile;

.field private mReturnHome:Z

.field private mStateDrawn:Z

.field private mTextTraveling:Lcom/dchoc/hud/HUDAutoTextField;


# direct methods
.method public constructor <init>()V
    .locals 4

    const/4 v3, 0x0

    const/4 v2, 0x1

    invoke-direct {p0}, Lcom/dchoc/windows/Window;-><init>()V

    const v0, 0x138fe

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/windows/WindowTraveling;->mBackground:Lcom/dchoc/spriteobject/SpriteObject;

    const v0, 0x13a2b

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/windows/WindowTraveling;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {p0}, Lcom/dchoc/windows/WindowTraveling;->initCollisions()V

    new-instance v0, Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {p0, v2}, Lcom/dchoc/windows/WindowTraveling;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/dchoc/hud/HUDAutoTextField;-><init>(Lcom/dchoc/spriteobject/CollisionBox;)V

    iput-object v0, p0, Lcom/dchoc/windows/WindowTraveling;->mTextTraveling:Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v0, p0, Lcom/dchoc/windows/WindowTraveling;->mTextTraveling:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v2, v2}, Lcom/dchoc/hud/HUDAutoTextField;->setCentered(ZZ)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowTraveling;->mTextTraveling:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDAutoTextField;->setSplitUsingWidth(Z)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowTraveling;->mTextTraveling:Lcom/dchoc/hud/HUDAutoTextField;

    const/16 v1, 0x829

    const/4 v2, 0x5

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/hud/HUDAutoTextField;->setText(II)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowTraveling;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v1, p0, Lcom/dchoc/windows/WindowTraveling;->mTextTraveling:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iput-boolean v3, p0, Lcom/dchoc/windows/WindowTraveling;->mReturnHome:Z

    iput-boolean v3, p0, Lcom/dchoc/windows/WindowTraveling;->mStateDrawn:Z

    iput-boolean v3, p0, Lcom/dchoc/windows/WindowTraveling;->mLoad:Z

    return-void
.end method


# virtual methods
.method public draw()V
    .locals 1

    invoke-super {p0}, Lcom/dchoc/windows/Window;->draw()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/dchoc/windows/WindowTraveling;->mStateDrawn:Z

    return-void
.end method

.method public logicUpdate(I)V
    .locals 4

    const/4 v3, 0x0

    invoke-super {p0, p1}, Lcom/dchoc/windows/Window;->logicUpdate(I)V

    iget v0, p0, Lcom/dchoc/windows/WindowTraveling;->mState:I

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/dchoc/windows/WindowTraveling;->mStateDrawn:Z

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/dchoc/idead/GameEngine;->getInstance()Lcom/dchoc/idead/GameEngine;

    move-result-object v0

    iget-boolean v1, p0, Lcom/dchoc/windows/WindowTraveling;->mLoad:Z

    if-eqz v1, :cond_2

    iput-boolean v3, p0, Lcom/dchoc/windows/WindowTraveling;->mLoad:Z

    iget-boolean v1, p0, Lcom/dchoc/windows/WindowTraveling;->mReturnHome:Z

    if-eqz v1, :cond_1

    const-string v1, "AJ"

    const-string v2, "WindowTravelling$logicUpdate mReturnHome "

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {v0}, Lcom/dchoc/idead/GameEngine;->loadHome()V

    :goto_0
    iput-boolean v3, p0, Lcom/dchoc/windows/WindowTraveling;->mReturnHome:Z

    :cond_0
    :goto_1
    return-void

    :cond_1
    const-string v1, "AJ"

    const-string v2, "WindowTravelling$logicUpdate mReturnHome ELSELSELSLE"

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v1, p0, Lcom/dchoc/windows/WindowTraveling;->mNeighbor:Lcom/dchoc/idead/player/NeighborProfile;

    invoke-virtual {v0, v1}, Lcom/dchoc/idead/GameEngine;->loadNeighbor(Lcom/dchoc/idead/player/NeighborProfile;)V

    goto :goto_0

    :cond_2
    invoke-virtual {v0}, Lcom/dchoc/idead/GameEngine;->getState()I

    move-result v1

    const/4 v2, 0x2

    if-eq v1, v2, :cond_3

    invoke-virtual {v0}, Lcom/dchoc/idead/GameEngine;->getState()I

    move-result v0

    const/4 v1, 0x4

    if-ne v0, v1, :cond_0

    :cond_3
    invoke-virtual {p0}, Lcom/dchoc/windows/WindowTraveling;->close()V

    goto :goto_1
.end method

.method public setNeighbor(Lcom/dchoc/idead/player/NeighborProfile;)V
    .locals 1

    if-nez p1, :cond_0

    :goto_0
    return-void

    :cond_0
    iput-object p1, p0, Lcom/dchoc/windows/WindowTraveling;->mNeighbor:Lcom/dchoc/idead/player/NeighborProfile;

    iget v0, p0, Lcom/dchoc/windows/WindowTraveling;->mState:I

    if-nez v0, :cond_1

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/dchoc/windows/WindowTraveling;->setState(I)V

    :cond_1
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/dchoc/windows/WindowTraveling;->mLoad:Z

    goto :goto_0
.end method

.method public setReturnHome()V
    .locals 2

    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/dchoc/windows/WindowTraveling;->mReturnHome:Z

    iget v0, p0, Lcom/dchoc/windows/WindowTraveling;->mState:I

    if-nez v0, :cond_0

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/dchoc/windows/WindowTraveling;->setState(I)V

    :cond_0
    iput-boolean v1, p0, Lcom/dchoc/windows/WindowTraveling;->mLoad:Z

    return-void
.end method

.method protected setState(I)V
    .locals 1

    invoke-super {p0, p1}, Lcom/dchoc/windows/Window;->setState(I)V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/dchoc/windows/WindowTraveling;->mStateDrawn:Z

    return-void
.end method
