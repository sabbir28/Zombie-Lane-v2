.class public abstract Lcom/dchoc/idead/objects/InteractiveObject;
.super Lcom/dchoc/idead/isometric/IsometricObject;


# direct methods
.method public constructor <init>(Lcom/dchoc/idead/isometric/IsometricScene;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/dchoc/idead/isometric/IsometricObject;-><init>(Lcom/dchoc/idead/isometric/IsometricScene;I)V

    return-void
.end method


# virtual methods
.method public canInteractWith(Lcom/dchoc/idead/characters/PlayerCharacter;)Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public init(FFLcom/dchoc/idead/items/Item;)V
    .locals 0

    invoke-super {p0, p1, p2, p3}, Lcom/dchoc/idead/isometric/IsometricObject;->init(FFLcom/dchoc/idead/items/Item;)V

    return-void
.end method

.method public interactWith(Lcom/dchoc/idead/characters/PlayerCharacter;)Lcom/dchoc/idead/actions/Action;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public touchEventOccured(Lcom/dchoc/idead/touch/TouchEvent;)V
    .locals 7

    const/4 v2, 0x5

    const/4 v6, 0x3

    const/4 v5, 0x0

    const/4 v4, -0x1

    const/4 v3, 0x1

    invoke-virtual {p0}, Lcom/dchoc/idead/objects/InteractiveObject;->getPlayer()Lcom/dchoc/idead/characters/PlayerCharacter;

    move-result-object v0

    invoke-virtual {p1}, Lcom/dchoc/idead/touch/TouchEvent;->getType()I

    move-result v1

    packed-switch v1, :pswitch_data_0

    :cond_0
    :goto_0
    return-void

    :pswitch_0
    invoke-virtual {p0, v0}, Lcom/dchoc/idead/objects/InteractiveObject;->canInteractWith(Lcom/dchoc/idead/characters/PlayerCharacter;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/dchoc/idead/objects/InteractiveObject;->getType()I

    move-result v0

    if-ne v0, v2, :cond_0

    :cond_1
    invoke-virtual {p0, v5}, Lcom/dchoc/idead/objects/InteractiveObject;->changeHighlightState(I)V

    goto :goto_0

    :pswitch_1
    iget v0, p0, Lcom/dchoc/idead/objects/InteractiveObject;->mHighlightState:I

    if-eq v0, v4, :cond_0

    invoke-virtual {p0, v5}, Lcom/dchoc/idead/objects/InteractiveObject;->showTooltip(Z)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0}, Lcom/dchoc/hud/HUD;->getTooltip(Lcom/dchoc/idead/isometric/IsometricObject;)Lcom/dchoc/windows/WindowTooltip;

    move-result-object v0

    if-eqz v0, :cond_2

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/dchoc/windows/WindowTooltip;->getTouchType()I

    move-result v0

    if-eq v0, v3, :cond_0

    :cond_2
    invoke-static {p0, v2, v4}, Lcom/dchoc/hud/HUD;->createSceneTooltip(Lcom/dchoc/idead/isometric/IsometricObject;II)V

    goto :goto_0

    :pswitch_2
    invoke-virtual {p0, v0}, Lcom/dchoc/idead/objects/InteractiveObject;->canInteractWith(Lcom/dchoc/idead/characters/PlayerCharacter;)Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/objects/InteractiveObject;->interactWith(Lcom/dchoc/idead/characters/PlayerCharacter;)Lcom/dchoc/idead/actions/Action;

    move-result-object v0

    if-eqz v0, :cond_4

    invoke-virtual {p0}, Lcom/dchoc/idead/objects/InteractiveObject;->showHealthBar()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-static {p0, v6, v5}, Lcom/dchoc/hud/HUD;->createHealthBar(Lcom/dchoc/idead/isometric/IsometricObject;IZ)V

    :cond_3
    invoke-virtual {p0, v3}, Lcom/dchoc/idead/objects/InteractiveObject;->showTooltip(Z)Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-static {p0, v6, v4}, Lcom/dchoc/hud/HUD;->createSceneTooltip(Lcom/dchoc/idead/isometric/IsometricObject;II)V

    :cond_4
    invoke-virtual {p0, v4}, Lcom/dchoc/idead/objects/InteractiveObject;->changeHighlightState(I)V

    goto :goto_0

    :cond_5
    iget v0, p0, Lcom/dchoc/idead/objects/InteractiveObject;->mType:I

    if-ne v0, v2, :cond_0

    invoke-virtual {p0, v3}, Lcom/dchoc/idead/objects/InteractiveObject;->setHighlighted(Z)V

    invoke-static {p0, v6, v3}, Lcom/dchoc/hud/HUD;->createHealthBar(Lcom/dchoc/idead/isometric/IsometricObject;IZ)V

    goto :goto_0

    :pswitch_3
    invoke-virtual {v0, p0}, Lcom/dchoc/idead/characters/PlayerCharacter;->hasActionWith(Lcom/dchoc/idead/isometric/IsometricObject;)Z

    move-result v0

    if-nez v0, :cond_7

    invoke-static {p0}, Lcom/dchoc/hud/HUD;->getHealthBar(Lcom/dchoc/idead/isometric/IsometricObject;)Lcom/dchoc/hud/HealthBar;

    move-result-object v0

    invoke-static {p0}, Lcom/dchoc/hud/HUD;->getTooltip(Lcom/dchoc/idead/isometric/IsometricObject;)Lcom/dchoc/windows/WindowTooltip;

    move-result-object v1

    if-eqz v0, :cond_6

    invoke-virtual {v0}, Lcom/dchoc/hud/HealthBar;->close()V

    :cond_6
    if-eqz v1, :cond_7

    invoke-virtual {v1, v3}, Lcom/dchoc/windows/WindowTooltip;->closeTooltip(Z)V

    :cond_7
    iput v4, p0, Lcom/dchoc/idead/objects/InteractiveObject;->mHighlightState:I

    invoke-virtual {p0, v5}, Lcom/dchoc/idead/objects/InteractiveObject;->setHighlighted(Z)V

    goto :goto_0

    :pswitch_4
    iget v1, p0, Lcom/dchoc/idead/objects/InteractiveObject;->mHighlightState:I

    if-eq v1, v4, :cond_c

    iget v1, p0, Lcom/dchoc/idead/objects/InteractiveObject;->mHighlightState:I

    if-eq v1, v3, :cond_8

    invoke-virtual {p0}, Lcom/dchoc/idead/objects/InteractiveObject;->getType()I

    move-result v1

    const/4 v2, 0x2

    if-ne v1, v2, :cond_b

    :cond_8
    invoke-virtual {p0, v0}, Lcom/dchoc/idead/objects/InteractiveObject;->canInteractWith(Lcom/dchoc/idead/characters/PlayerCharacter;)Z

    move-result v1

    if-eqz v1, :cond_b

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/objects/InteractiveObject;->interactWith(Lcom/dchoc/idead/characters/PlayerCharacter;)Lcom/dchoc/idead/actions/Action;

    move-result-object v1

    if-eqz v1, :cond_b

    invoke-virtual {p0}, Lcom/dchoc/idead/objects/InteractiveObject;->showHealthBar()Z

    move-result v1

    if-eqz v1, :cond_9

    invoke-static {p0, v6, v5}, Lcom/dchoc/hud/HUD;->createHealthBar(Lcom/dchoc/idead/isometric/IsometricObject;IZ)V

    :cond_9
    invoke-virtual {p0, v3}, Lcom/dchoc/idead/objects/InteractiveObject;->showTooltip(Z)Z

    move-result v1

    if-eqz v1, :cond_b

    invoke-static {p0}, Lcom/dchoc/hud/HUD;->getTooltip(Lcom/dchoc/idead/isometric/IsometricObject;)Lcom/dchoc/windows/WindowTooltip;

    move-result-object v1

    if-eqz v1, :cond_a

    if-eqz v1, :cond_b

    invoke-virtual {v1}, Lcom/dchoc/windows/WindowTooltip;->getTouchType()I

    move-result v1

    if-eq v1, v3, :cond_b

    :cond_a
    invoke-static {p0, v6, v4}, Lcom/dchoc/hud/HUD;->createSceneTooltip(Lcom/dchoc/idead/isometric/IsometricObject;II)V

    :cond_b
    invoke-virtual {p0, v4}, Lcom/dchoc/idead/objects/InteractiveObject;->changeHighlightState(I)V

    :cond_c
    invoke-virtual {v0, p0}, Lcom/dchoc/idead/characters/PlayerCharacter;->hasActionWith(Lcom/dchoc/idead/isometric/IsometricObject;)Z

    move-result v0

    if-nez v0, :cond_d

    invoke-static {p0}, Lcom/dchoc/hud/HUD;->getHealthBar(Lcom/dchoc/idead/isometric/IsometricObject;)Lcom/dchoc/hud/HealthBar;

    move-result-object v0

    if-eqz v0, :cond_d

    invoke-virtual {v0}, Lcom/dchoc/hud/HealthBar;->getTouchType()I

    move-result v1

    if-nez v1, :cond_d

    invoke-virtual {v0}, Lcom/dchoc/hud/HealthBar;->close()V

    :cond_d
    invoke-static {p0}, Lcom/dchoc/hud/HUD;->getTooltip(Lcom/dchoc/idead/isometric/IsometricObject;)Lcom/dchoc/windows/WindowTooltip;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/dchoc/windows/WindowTooltip;->getTouchType()I

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {v0, v3}, Lcom/dchoc/windows/WindowTooltip;->closeTooltip(Z)V

    goto/16 :goto_0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_0
        :pswitch_4
        :pswitch_2
        :pswitch_3
        :pswitch_1
    .end packed-switch
.end method
