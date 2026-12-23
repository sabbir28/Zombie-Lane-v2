.class public Lcom/dchoc/idead/characters/NeighborCharacter;
.super Lcom/dchoc/idead/characters/PlayerCharacter;


# instance fields
.field protected mNeighbor:Lcom/dchoc/idead/player/NeighborProfile;


# direct methods
.method public constructor <init>(Lcom/dchoc/idead/isometric/IsometricScene;)V
    .locals 1

    invoke-direct {p0, p1}, Lcom/dchoc/idead/characters/PlayerCharacter;-><init>(Lcom/dchoc/idead/isometric/IsometricScene;)V

    const/4 v0, 0x7

    iput v0, p0, Lcom/dchoc/idead/characters/NeighborCharacter;->mType:I

    return-void
.end method


# virtual methods
.method protected addFloater(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public getProfile()Lcom/dchoc/idead/player/NeighborProfile;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/characters/NeighborCharacter;->mNeighbor:Lcom/dchoc/idead/player/NeighborProfile;

    return-object v0
.end method

.method public init(FFLcom/dchoc/idead/items/PlayerItem;Lcom/dchoc/idead/player/NeighborProfile;Lcom/dchoc/idead/player/AvatarDescription;)V
    .locals 0

    invoke-super {p0, p1, p2, p3, p5}, Lcom/dchoc/idead/characters/PlayerCharacter;->init(FFLcom/dchoc/idead/items/PlayerItem;Lcom/dchoc/idead/player/AvatarDescription;)V

    iput-object p4, p0, Lcom/dchoc/idead/characters/NeighborCharacter;->mNeighbor:Lcom/dchoc/idead/player/NeighborProfile;

    return-void
.end method

.method public interactWith(Lcom/dchoc/idead/characters/PlayerCharacter;)Lcom/dchoc/idead/actions/Action;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public isNeighbor()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public logicUpdate(I)I
    .locals 1

    invoke-super {p0, p1}, Lcom/dchoc/idead/characters/PlayerCharacter;->logicUpdate(I)I

    move-result v0

    if-eqz v0, :cond_0

    :goto_0
    return v0

    :cond_0
    invoke-static {}, Lcom/dchoc/idead/GameEngine;->getInstance()Lcom/dchoc/idead/GameEngine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/GameEngine;->isVisitingNeighbor()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/dchoc/idead/characters/NeighborCharacter;->hasActions()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/dchoc/idead/characters/NeighborCharacter;->mNeighbor:Lcom/dchoc/idead/player/NeighborProfile;

    invoke-virtual {v0}, Lcom/dchoc/idead/player/NeighborProfile;->hasActions()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/dchoc/idead/characters/NeighborCharacter;->mNeighbor:Lcom/dchoc/idead/player/NeighborProfile;

    invoke-virtual {v0}, Lcom/dchoc/idead/player/NeighborProfile;->popAction()Lcom/dchoc/idead/actions/ActionTarget;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {v0, p0}, Lcom/dchoc/idead/actions/ActionTarget;->tryInteractWith(Lcom/dchoc/idead/characters/NeighborCharacter;)Lcom/dchoc/idead/actions/Action;

    move-result-object v0

    if-nez v0, :cond_1

    :cond_1
    const/4 v0, 0x0

    goto :goto_0

    :cond_2
    const/4 v0, 0x1

    goto :goto_0
.end method

.method public remove()V
    .locals 2

    invoke-super {p0}, Lcom/dchoc/idead/characters/PlayerCharacter;->remove()V

    invoke-static {}, Lcom/dchoc/hud/HUD;->getInGame()Lcom/dchoc/hud/HUDGame;

    move-result-object v0

    iget-object v1, p0, Lcom/dchoc/idead/characters/NeighborCharacter;->mNeighbor:Lcom/dchoc/idead/player/NeighborProfile;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDGame;->removeAcceptHelp(Lcom/dchoc/idead/player/NeighborProfile;)V

    return-void
.end method
