.class public Lcom/dchoc/hud/HUD;
.super Ljava/lang/Object;


# static fields
.field public static DEBUG:Z = false

.field public static final DEBUG_CHRISTMAS_GIFTS:Z = false

.field public static final DEBUG_CHRISTMAS_POPUP:Z = false

.field public static final DEBUG_FORCED_UNLOCK_ITEMS_IN_SHOP:Z = false

.field public static final DEBUG_FORCE_ACCEPT_ALL_MISSIONS:Z = false

.field public static final DEBUG_FORCE_UNLOCK_MISSIONS:Z = false

.field public static final DEBUG_FORCE_UNLOCK_SURVIVAL_TIPS:Z = false

.field public static final DEBUG_TEST_NEW_ITEM_WINDOW:Z = false

.field public static final STATE_BUYING:I = 0x4

.field public static final STATE_HIRING:I = 0x7

.field public static final STATE_HOME:I = 0x1

.field public static final STATE_MOVING:I = 0x8

.field public static final STATE_NONE:I = 0x0

.field public static final STATE_PLANTING:I = 0x3

.field public static final STATE_SELECTING:I = 0x5

.field public static final STATE_TUTORIAL:I = 0x6

.field public static final STATE_VISITING_NEIGHBOR:I = 0x2

.field private static final TOOLTIP_MAX:I = 0x14

.field public static UPDATE_GAME:Z

.field private static smHealthBarIndex:I

.field private static smHealthBars:[Lcom/dchoc/hud/HealthBar;

.field private static smInGame:Lcom/dchoc/hud/HUDGame;

.field private static smState:I

.field private static smTooltipIndex:I

.field private static smTooltips:[Lcom/dchoc/windows/WindowTooltip;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x0

    sput-boolean v0, Lcom/dchoc/hud/HUD;->DEBUG:Z

    const/4 v0, 0x1

    sput-boolean v0, Lcom/dchoc/hud/HUD;->UPDATE_GAME:Z

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static changeState(I)V
    .locals 2

    packed-switch p0, :pswitch_data_0

    :goto_0
    :pswitch_0
    sput p0, Lcom/dchoc/hud/HUD;->smState:I

    return-void

    :pswitch_1
    sget-object v0, Lcom/dchoc/hud/HUD;->smInGame:Lcom/dchoc/hud/HUDGame;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDGame;->changeState(I)V

    goto :goto_0

    :pswitch_2
    sget-object v0, Lcom/dchoc/hud/HUD;->smInGame:Lcom/dchoc/hud/HUDGame;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDGame;->changeState(I)V

    goto :goto_0

    :pswitch_3
    sget-object v0, Lcom/dchoc/hud/HUD;->smInGame:Lcom/dchoc/hud/HUDGame;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDGame;->changeState(I)V

    goto :goto_0

    :pswitch_4
    sget-object v0, Lcom/dchoc/hud/HUD;->smInGame:Lcom/dchoc/hud/HUDGame;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDGame;->changeState(I)V

    goto :goto_0

    :pswitch_5
    sget-object v0, Lcom/dchoc/hud/HUD;->smInGame:Lcom/dchoc/hud/HUDGame;

    const/4 v1, 0x5

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDGame;->changeState(I)V

    goto :goto_0

    :pswitch_6
    sget-object v0, Lcom/dchoc/hud/HUD;->smInGame:Lcom/dchoc/hud/HUDGame;

    const/4 v1, 0x6

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDGame;->changeState(I)V

    goto :goto_0

    :pswitch_7
    sget-object v0, Lcom/dchoc/hud/HUD;->smInGame:Lcom/dchoc/hud/HUDGame;

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDGame;->changeState(I)V

    goto :goto_0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_2
        :pswitch_3
        :pswitch_4
        :pswitch_5
        :pswitch_0
        :pswitch_6
        :pswitch_7
    .end packed-switch
.end method

.method public static checkHealthBarAfterAction(Lcom/dchoc/idead/isometric/IsometricObject;)V
    .locals 2

    const/4 v0, 0x0

    :goto_0
    sget-object v1, Lcom/dchoc/hud/HUD;->smHealthBars:[Lcom/dchoc/hud/HealthBar;

    array-length v1, v1

    if-ge v0, v1, :cond_1

    sget-object v1, Lcom/dchoc/hud/HUD;->smHealthBars:[Lcom/dchoc/hud/HealthBar;

    aget-object v1, v1, v0

    invoke-virtual {v1}, Lcom/dchoc/hud/HealthBar;->isClosed()Z

    move-result v1

    if-nez v1, :cond_0

    sget-object v1, Lcom/dchoc/hud/HUD;->smHealthBars:[Lcom/dchoc/hud/HealthBar;

    aget-object v1, v1, v0

    invoke-virtual {v1, p0}, Lcom/dchoc/hud/HealthBar;->checkCloseAfterAction(Lcom/dchoc/idead/isometric/IsometricObject;)V

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public static checkHealthBarClose(Lcom/dchoc/idead/touch/TouchEvent;)V
    .locals 2

    const/4 v0, 0x0

    :goto_0
    sget-object v1, Lcom/dchoc/hud/HUD;->smHealthBars:[Lcom/dchoc/hud/HealthBar;

    array-length v1, v1

    if-ge v0, v1, :cond_1

    sget-object v1, Lcom/dchoc/hud/HUD;->smHealthBars:[Lcom/dchoc/hud/HealthBar;

    aget-object v1, v1, v0

    invoke-virtual {v1}, Lcom/dchoc/hud/HealthBar;->isClosed()Z

    move-result v1

    if-nez v1, :cond_0

    sget-object v1, Lcom/dchoc/hud/HUD;->smHealthBars:[Lcom/dchoc/hud/HealthBar;

    aget-object v1, v1, v0

    invoke-virtual {v1, p0}, Lcom/dchoc/hud/HealthBar;->checkCloseAfterRelease(Lcom/dchoc/idead/touch/TouchEvent;)V

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method private static checkTooltipClose(Lcom/dchoc/idead/touch/TouchEvent;)V
    .locals 2

    invoke-virtual {p0}, Lcom/dchoc/idead/touch/TouchEvent;->getType()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_1

    const/4 v0, 0x0

    :goto_0
    sget-object v1, Lcom/dchoc/hud/HUD;->smTooltips:[Lcom/dchoc/windows/WindowTooltip;

    array-length v1, v1

    if-ge v0, v1, :cond_1

    sget-object v1, Lcom/dchoc/hud/HUD;->smTooltips:[Lcom/dchoc/windows/WindowTooltip;

    aget-object v1, v1, v0

    invoke-virtual {v1}, Lcom/dchoc/windows/WindowTooltip;->isClosed()Z

    move-result v1

    if-nez v1, :cond_0

    sget-object v1, Lcom/dchoc/hud/HUD;->smTooltips:[Lcom/dchoc/windows/WindowTooltip;

    aget-object v1, v1, v0

    invoke-virtual {v1}, Lcom/dchoc/windows/WindowTooltip;->checkCloseAfterRelease()V

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public static closeHealthBars(ZZ)V
    .locals 5

    const/4 v3, 0x1

    const/4 v1, 0x0

    move v0, v1

    :goto_0
    sget-object v2, Lcom/dchoc/hud/HUD;->smHealthBars:[Lcom/dchoc/hud/HealthBar;

    array-length v2, v2

    if-ge v0, v2, :cond_3

    sget-object v2, Lcom/dchoc/hud/HUD;->smHealthBars:[Lcom/dchoc/hud/HealthBar;

    aget-object v2, v2, v0

    if-eqz v2, :cond_0

    sget-object v2, Lcom/dchoc/hud/HUD;->smHealthBars:[Lcom/dchoc/hud/HealthBar;

    aget-object v2, v2, v0

    invoke-virtual {v2}, Lcom/dchoc/hud/HealthBar;->isClosed()Z

    move-result v2

    if-nez v2, :cond_0

    if-eqz p0, :cond_1

    move v2, v3

    :goto_1
    if-eqz v2, :cond_0

    if-eqz p1, :cond_2

    sget-object v2, Lcom/dchoc/hud/HUD;->smHealthBars:[Lcom/dchoc/hud/HealthBar;

    aget-object v2, v2, v0

    invoke-virtual {v2}, Lcom/dchoc/hud/HealthBar;->getTouchType()I

    move-result v2

    if-nez v2, :cond_0

    sget-object v2, Lcom/dchoc/hud/HUD;->smHealthBars:[Lcom/dchoc/hud/HealthBar;

    aget-object v2, v2, v0

    invoke-virtual {v2}, Lcom/dchoc/hud/HealthBar;->close()V

    :cond_0
    :goto_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    invoke-static {}, Lcom/dchoc/idead/isometric/IsometricUtils;->getScene()Lcom/dchoc/idead/isometric/IsometricScene;

    move-result-object v2

    invoke-virtual {v2}, Lcom/dchoc/idead/isometric/IsometricScene;->getPlayer()Lcom/dchoc/idead/characters/PlayerCharacter;

    move-result-object v2

    sget-object v4, Lcom/dchoc/hud/HUD;->smHealthBars:[Lcom/dchoc/hud/HealthBar;

    aget-object v4, v4, v0

    invoke-virtual {v4}, Lcom/dchoc/hud/HealthBar;->getTargetObject()Lcom/dchoc/idead/isometric/IsometricObject;

    move-result-object v4

    invoke-virtual {v2, v4}, Lcom/dchoc/idead/characters/PlayerCharacter;->hasActionWith(Lcom/dchoc/idead/isometric/IsometricObject;)Z

    move-result v2

    if-nez v2, :cond_4

    move v2, v3

    goto :goto_1

    :cond_2
    sget-object v2, Lcom/dchoc/hud/HUD;->smHealthBars:[Lcom/dchoc/hud/HealthBar;

    aget-object v2, v2, v0

    invoke-virtual {v2}, Lcom/dchoc/hud/HealthBar;->close()V

    goto :goto_2

    :cond_3
    return-void

    :cond_4
    move v2, v1

    goto :goto_1
.end method

.method public static closeTooltips(Z)V
    .locals 3

    const/4 v2, 0x1

    const/4 v0, 0x0

    :goto_0
    sget-object v1, Lcom/dchoc/hud/HUD;->smTooltips:[Lcom/dchoc/windows/WindowTooltip;

    array-length v1, v1

    if-ge v0, v1, :cond_2

    sget-object v1, Lcom/dchoc/hud/HUD;->smTooltips:[Lcom/dchoc/windows/WindowTooltip;

    aget-object v1, v1, v0

    if-eqz v1, :cond_0

    sget-object v1, Lcom/dchoc/hud/HUD;->smTooltips:[Lcom/dchoc/windows/WindowTooltip;

    aget-object v1, v1, v0

    invoke-virtual {v1}, Lcom/dchoc/windows/WindowTooltip;->isClosed()Z

    move-result v1

    if-nez v1, :cond_0

    if-eqz p0, :cond_1

    sget-object v1, Lcom/dchoc/hud/HUD;->smTooltips:[Lcom/dchoc/windows/WindowTooltip;

    aget-object v1, v1, v0

    invoke-virtual {v1}, Lcom/dchoc/windows/WindowTooltip;->getTouchType()I

    move-result v1

    if-nez v1, :cond_0

    sget-object v1, Lcom/dchoc/hud/HUD;->smTooltips:[Lcom/dchoc/windows/WindowTooltip;

    aget-object v1, v1, v0

    invoke-virtual {v1, v2}, Lcom/dchoc/windows/WindowTooltip;->closeTooltip(Z)V

    :cond_0
    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    sget-object v1, Lcom/dchoc/hud/HUD;->smTooltips:[Lcom/dchoc/windows/WindowTooltip;

    aget-object v1, v1, v0

    invoke-virtual {v1, v2}, Lcom/dchoc/windows/WindowTooltip;->closeTooltip(Z)V

    goto :goto_1

    :cond_2
    return-void
.end method

.method public static createHealthBar(Lcom/dchoc/idead/isometric/IsometricObject;IZ)V
    .locals 6

    const/4 v1, 0x0

    const/4 v4, -0x1

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/dchoc/idead/isometric/IsometricObject;->getType()I

    move-result v0

    if-eq v0, v3, :cond_0

    invoke-virtual {p0}, Lcom/dchoc/idead/isometric/IsometricObject;->getType()I

    move-result v0

    const/4 v5, 0x7

    if-ne v0, v5, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    invoke-static {}, Lcom/dchoc/idead/tutorial/TutorialFlow;->isCompleted()Z

    move-result v0

    if-nez v0, :cond_2

    invoke-static {}, Lcom/dchoc/idead/tutorial/TutorialFlow;->isCompleted()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {}, Lcom/dchoc/idead/tutorial/TutorialFlow;->getState()I

    move-result v0

    if-ne v0, v2, :cond_0

    invoke-virtual {p0}, Lcom/dchoc/idead/isometric/IsometricObject;->getType()I

    move-result v0

    if-ne v0, v2, :cond_0

    :cond_2
    invoke-virtual {p0}, Lcom/dchoc/idead/isometric/IsometricObject;->getType()I

    move-result v0

    const/4 v5, 0x6

    if-ne v0, v5, :cond_7

    move-object v0, p0

    check-cast v0, Lcom/dchoc/idead/objects/FarmingObject;

    invoke-virtual {v0}, Lcom/dchoc/idead/objects/FarmingObject;->isWithered()Z

    move-result v0

    if-eqz v0, :cond_7

    move v0, v1

    :goto_1
    if-eqz v0, :cond_0

    const/4 v0, 0x5

    if-ne p1, v0, :cond_4

    :goto_2
    if-eq v1, v4, :cond_0

    invoke-static {p0}, Lcom/dchoc/hud/HUD;->getHealthBar(Lcom/dchoc/idead/isometric/IsometricObject;)Lcom/dchoc/hud/HealthBar;

    move-result-object v0

    if-nez v0, :cond_3

    invoke-static {}, Lcom/dchoc/hud/HUD;->getNextHealthBar()Lcom/dchoc/hud/HealthBar;

    move-result-object v0

    :cond_3
    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HealthBar;->setTouchType(I)V

    invoke-virtual {v0, p0}, Lcom/dchoc/hud/HealthBar;->initNewBar(Lcom/dchoc/idead/isometric/IsometricObject;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Lcom/dchoc/hud/HealthBar;->setBar()V

    goto :goto_0

    :cond_4
    const/4 v0, 0x3

    if-ne p1, v0, :cond_6

    if-eqz p2, :cond_5

    move v1, v2

    goto :goto_2

    :cond_5
    move v1, v3

    goto :goto_2

    :cond_6
    move v1, v4

    goto :goto_2

    :cond_7
    move v0, v3

    goto :goto_1
.end method

.method public static createSceneTooltip(Lcom/dchoc/idead/isometric/IsometricObject;II)V
    .locals 1

    const/4 v0, 0x0

    invoke-static {p0, p1, p2, v0}, Lcom/dchoc/hud/HUD;->createSceneTooltip(Lcom/dchoc/idead/isometric/IsometricObject;IILjava/lang/String;)V

    return-void
.end method

.method public static createSceneTooltip(Lcom/dchoc/idead/isometric/IsometricObject;IILjava/lang/String;)V
    .locals 6

    const/4 v5, 0x3

    const/4 v4, 0x2

    const/4 v3, 0x1

    const/4 v0, -0x1

    invoke-static {}, Lcom/dchoc/windows/WindowTooltip;->isEnableTooltips()Z

    move-result v1

    if-eqz v1, :cond_0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/dchoc/idead/isometric/IsometricObject;->getType()I

    move-result v1

    if-eq v1, v3, :cond_0

    invoke-virtual {p0}, Lcom/dchoc/idead/isometric/IsometricObject;->getType()I

    move-result v1

    const/4 v2, 0x7

    if-ne v1, v2, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    if-ne p1, v5, :cond_2

    invoke-static {p0}, Lcom/dchoc/hud/HUD;->isTappedTooltipObject(Lcom/dchoc/idead/isometric/IsometricObject;)Z

    move-result v1

    if-eqz v1, :cond_0

    :cond_2
    invoke-static {}, Lcom/dchoc/idead/tutorial/TutorialFlow;->isCompleted()Z

    move-result v1

    if-nez v1, :cond_3

    invoke-static {}, Lcom/dchoc/idead/tutorial/TutorialFlow;->isCompleted()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-static {}, Lcom/dchoc/idead/tutorial/TutorialFlow;->getState()I

    move-result v1

    if-ne v1, v4, :cond_0

    invoke-virtual {p0}, Lcom/dchoc/idead/isometric/IsometricObject;->getType()I

    move-result v1

    if-ne v1, v4, :cond_0

    :cond_3
    const/4 v1, 0x5

    if-ne p1, v1, :cond_6

    const/4 v3, 0x0

    :cond_4
    :goto_1
    if-eq v3, v0, :cond_0

    invoke-static {p0}, Lcom/dchoc/hud/HUD;->getHealthBar(Lcom/dchoc/idead/isometric/IsometricObject;)Lcom/dchoc/hud/HealthBar;

    move-result-object v2

    invoke-static {p0}, Lcom/dchoc/hud/HUD;->getTooltip(Lcom/dchoc/idead/isometric/IsometricObject;)Lcom/dchoc/windows/WindowTooltip;

    move-result-object v1

    if-nez v1, :cond_5

    invoke-static {}, Lcom/dchoc/hud/HUD;->getNextTooltip()Lcom/dchoc/windows/WindowTooltip;

    move-result-object v1

    :cond_5
    move-object v0, p0

    move v4, p2

    move-object v5, p3

    invoke-static/range {v0 .. v5}, Lcom/dchoc/hud/HUD;->initSceneTooltip(Lcom/dchoc/idead/isometric/IsometricObject;Lcom/dchoc/windows/WindowTooltip;Lcom/dchoc/hud/HealthBar;IILjava/lang/String;)V

    goto :goto_0

    :cond_6
    if-eq p1, v5, :cond_4

    move v3, v0

    goto :goto_1
.end method

.method public static createTooltip(IIIII)V
    .locals 7

    const/4 v6, 0x0

    invoke-static {}, Lcom/dchoc/hud/HUD;->getNextTooltip()Lcom/dchoc/windows/WindowTooltip;

    move-result-object v0

    invoke-virtual {v0, v6}, Lcom/dchoc/windows/WindowTooltip;->initNewTooltip(Lcom/dchoc/idead/isometric/IsometricObject;)V

    move v1, p4

    move v2, p0

    move v3, p1

    move v4, p2

    move v5, p3

    invoke-virtual/range {v0 .. v6}, Lcom/dchoc/windows/WindowTooltip;->setTooltip(IIIIILcom/dchoc/hud/HealthBar;)V

    return-void
.end method

.method public static drawHUD()V
    .locals 2

    invoke-static {}, Lcom/dchoc/hud/HUD;->drawHealthBars()V

    const/4 v0, 0x1

    invoke-static {v0}, Lcom/dchoc/hud/HUD;->drawTooltips(Z)V

    invoke-static {}, Lcom/dchoc/hud/HUD;->isSceneActive()Z

    move-result v0

    if-nez v0, :cond_0

    const/16 v0, 0x9

    invoke-static {v0}, Lcom/dchoc/hud/WindowManager;->isNPCDialogOpen(I)Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    sget-object v0, Lcom/dchoc/hud/HUD;->smInGame:Lcom/dchoc/hud/HUDGame;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDGame;->draw()V

    :cond_1
    const/16 v0, 0xd

    invoke-static {v0}, Lcom/dchoc/hud/WindowManager;->isNPCDialogOpen(I)Z

    move-result v0

    if-eqz v0, :cond_2

    sget-object v0, Lcom/dchoc/hud/HUD;->smInGame:Lcom/dchoc/hud/HUDGame;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDGame;->draw()V

    sget-object v0, Lcom/dchoc/hud/HUD;->smInGame:Lcom/dchoc/hud/HUDGame;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDGame;->getFoldable()Lcom/dchoc/hud/HUDFoldable;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDFoldable;->changeState(I)V

    :cond_2
    const/4 v0, 0x0

    invoke-static {v0}, Lcom/dchoc/hud/HUD;->drawTooltips(Z)V

    invoke-static {}, Lcom/dchoc/hud/WindowManager;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_3

    invoke-static {}, Lcom/dchoc/hud/WindowManager;->firstOpenedWindow()Lcom/dchoc/windows/Window;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/windows/Window;->draw()V

    invoke-static {}, Lcom/dchoc/idead/tutorial/TutorialFlow;->isCompleted()Z

    move-result v0

    if-nez v0, :cond_3

    invoke-static {}, Lcom/dchoc/hud/HUD;->getComboMeter()Lcom/dchoc/hud/HUDCombo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDCombo;->draw()V

    :cond_3
    return-void
.end method

.method private static drawHealthBars()V
    .locals 2

    const/4 v0, 0x0

    :goto_0
    sget-object v1, Lcom/dchoc/hud/HUD;->smHealthBars:[Lcom/dchoc/hud/HealthBar;

    array-length v1, v1

    if-ge v0, v1, :cond_1

    sget-object v1, Lcom/dchoc/hud/HUD;->smHealthBars:[Lcom/dchoc/hud/HealthBar;

    aget-object v1, v1, v0

    invoke-virtual {v1}, Lcom/dchoc/hud/HealthBar;->isClosed()Z

    move-result v1

    if-nez v1, :cond_0

    sget-object v1, Lcom/dchoc/hud/HUD;->smHealthBars:[Lcom/dchoc/hud/HealthBar;

    aget-object v1, v1, v0

    invoke-virtual {v1}, Lcom/dchoc/hud/HealthBar;->draw()V

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method private static drawTooltips(Z)V
    .locals 4

    const/4 v1, 0x0

    move v0, v1

    :goto_0
    sget-object v2, Lcom/dchoc/hud/HUD;->smTooltips:[Lcom/dchoc/windows/WindowTooltip;

    array-length v2, v2

    if-ge v0, v2, :cond_4

    sget-object v2, Lcom/dchoc/hud/HUD;->smTooltips:[Lcom/dchoc/windows/WindowTooltip;

    aget-object v2, v2, v0

    invoke-virtual {v2}, Lcom/dchoc/windows/WindowTooltip;->isClosed()Z

    move-result v2

    if-nez v2, :cond_2

    sget-object v2, Lcom/dchoc/hud/HUD;->smTooltips:[Lcom/dchoc/windows/WindowTooltip;

    aget-object v2, v2, v0

    invoke-virtual {v2}, Lcom/dchoc/windows/WindowTooltip;->getTooltipType()I

    move-result v2

    const/16 v3, 0x19

    if-gt v3, v2, :cond_3

    const/16 v3, 0x1a

    if-gt v2, v3, :cond_3

    const/4 v2, 0x1

    :goto_1
    if-eqz p0, :cond_0

    if-nez v2, :cond_1

    :cond_0
    if-nez p0, :cond_2

    if-nez v2, :cond_2

    :cond_1
    sget-object v2, Lcom/dchoc/hud/HUD;->smTooltips:[Lcom/dchoc/windows/WindowTooltip;

    aget-object v2, v2, v0

    invoke-virtual {v2}, Lcom/dchoc/windows/WindowTooltip;->draw()V

    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_3
    move v2, v1

    goto :goto_1

    :cond_4
    return-void
.end method

.method public static getComboMeter()Lcom/dchoc/hud/HUDCombo;
    .locals 1

    sget-object v0, Lcom/dchoc/hud/HUD;->smInGame:Lcom/dchoc/hud/HUDGame;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDGame;->getCombo()Lcom/dchoc/hud/HUDCombo;

    move-result-object v0

    return-object v0
.end method

.method public static getHealthBar(Lcom/dchoc/idead/isometric/IsometricObject;)Lcom/dchoc/hud/HealthBar;
    .locals 2

    if-eqz p0, :cond_1

    const/4 v0, 0x0

    :goto_0
    sget-object v1, Lcom/dchoc/hud/HUD;->smHealthBars:[Lcom/dchoc/hud/HealthBar;

    array-length v1, v1

    if-ge v0, v1, :cond_1

    sget-object v1, Lcom/dchoc/hud/HUD;->smHealthBars:[Lcom/dchoc/hud/HealthBar;

    aget-object v1, v1, v0

    invoke-virtual {v1}, Lcom/dchoc/hud/HealthBar;->isClosed()Z

    move-result v1

    if-nez v1, :cond_0

    sget-object v1, Lcom/dchoc/hud/HUD;->smHealthBars:[Lcom/dchoc/hud/HealthBar;

    aget-object v1, v1, v0

    invoke-virtual {v1}, Lcom/dchoc/hud/HealthBar;->getTargetObject()Lcom/dchoc/idead/isometric/IsometricObject;

    move-result-object v1

    if-eqz v1, :cond_0

    sget-object v1, Lcom/dchoc/hud/HUD;->smHealthBars:[Lcom/dchoc/hud/HealthBar;

    aget-object v1, v1, v0

    invoke-virtual {v1}, Lcom/dchoc/hud/HealthBar;->getTargetObject()Lcom/dchoc/idead/isometric/IsometricObject;

    move-result-object v1

    if-ne v1, p0, :cond_0

    sget-object v1, Lcom/dchoc/hud/HUD;->smHealthBars:[Lcom/dchoc/hud/HealthBar;

    aget-object v0, v1, v0

    :goto_1
    return-object v0

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    goto :goto_1
.end method

.method public static getInGame()Lcom/dchoc/hud/HUDGame;
    .locals 1

    sget-object v0, Lcom/dchoc/hud/HUD;->smInGame:Lcom/dchoc/hud/HUDGame;

    return-object v0
.end method

.method public static getMissions()Lcom/dchoc/hud/HUDMissions;
    .locals 1

    sget-object v0, Lcom/dchoc/hud/HUD;->smInGame:Lcom/dchoc/hud/HUDGame;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDGame;->getMissions()Lcom/dchoc/hud/HUDMissions;

    move-result-object v0

    return-object v0
.end method

.method public static getNextHealthBar()Lcom/dchoc/hud/HealthBar;
    .locals 2

    sget v0, Lcom/dchoc/hud/HUD;->smHealthBarIndex:I

    const/16 v1, 0x14

    if-ne v0, v1, :cond_0

    const/4 v0, 0x0

    sput v0, Lcom/dchoc/hud/HUD;->smHealthBarIndex:I

    :cond_0
    sget-object v0, Lcom/dchoc/hud/HUD;->smHealthBars:[Lcom/dchoc/hud/HealthBar;

    sget v1, Lcom/dchoc/hud/HUD;->smHealthBarIndex:I

    aget-object v0, v0, v1

    sget v1, Lcom/dchoc/hud/HUD;->smHealthBarIndex:I

    add-int/lit8 v1, v1, 0x1

    sput v1, Lcom/dchoc/hud/HUD;->smHealthBarIndex:I

    return-object v0
.end method

.method public static getNextTooltip()Lcom/dchoc/windows/WindowTooltip;
    .locals 2

    sget v0, Lcom/dchoc/hud/HUD;->smTooltipIndex:I

    const/16 v1, 0x14

    if-ne v0, v1, :cond_0

    const/4 v0, 0x0

    sput v0, Lcom/dchoc/hud/HUD;->smTooltipIndex:I

    :cond_0
    sget-object v0, Lcom/dchoc/hud/HUD;->smTooltips:[Lcom/dchoc/windows/WindowTooltip;

    sget v1, Lcom/dchoc/hud/HUD;->smTooltipIndex:I

    aget-object v0, v0, v1

    sget v1, Lcom/dchoc/hud/HUD;->smTooltipIndex:I

    add-int/lit8 v1, v1, 0x1

    sput v1, Lcom/dchoc/hud/HUD;->smTooltipIndex:I

    return-object v0
.end method

.method public static getState()I
    .locals 1

    sget v0, Lcom/dchoc/hud/HUD;->smState:I

    return v0
.end method

.method public static getTooltip(Lcom/dchoc/idead/isometric/IsometricObject;)Lcom/dchoc/windows/WindowTooltip;
    .locals 2

    if-eqz p0, :cond_1

    const/4 v0, 0x0

    :goto_0
    sget-object v1, Lcom/dchoc/hud/HUD;->smTooltips:[Lcom/dchoc/windows/WindowTooltip;

    array-length v1, v1

    if-ge v0, v1, :cond_1

    sget-object v1, Lcom/dchoc/hud/HUD;->smTooltips:[Lcom/dchoc/windows/WindowTooltip;

    aget-object v1, v1, v0

    invoke-virtual {v1}, Lcom/dchoc/windows/WindowTooltip;->isClosed()Z

    move-result v1

    if-nez v1, :cond_0

    sget-object v1, Lcom/dchoc/hud/HUD;->smTooltips:[Lcom/dchoc/windows/WindowTooltip;

    aget-object v1, v1, v0

    invoke-virtual {v1}, Lcom/dchoc/windows/WindowTooltip;->getTargetObject()Lcom/dchoc/idead/isometric/IsometricObject;

    move-result-object v1

    if-eqz v1, :cond_0

    sget-object v1, Lcom/dchoc/hud/HUD;->smTooltips:[Lcom/dchoc/windows/WindowTooltip;

    aget-object v1, v1, v0

    invoke-virtual {v1}, Lcom/dchoc/windows/WindowTooltip;->getTargetObject()Lcom/dchoc/idead/isometric/IsometricObject;

    move-result-object v1

    if-ne v1, p0, :cond_0

    sget-object v1, Lcom/dchoc/hud/HUD;->smTooltips:[Lcom/dchoc/windows/WindowTooltip;

    aget-object v0, v1, v0

    :goto_1
    return-object v0

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    goto :goto_1
.end method

.method public static init()V
    .locals 7

    const/16 v6, 0x23

    const/16 v5, 0x22

    const/16 v2, 0x21

    const/16 v4, 0x14

    const/4 v1, 0x0

    invoke-static {}, Lcom/dchoc/hud/PaperDoll;->init()V

    new-instance v0, Lcom/dchoc/hud/HUDGame;

    invoke-direct {v0}, Lcom/dchoc/hud/HUDGame;-><init>()V

    sput-object v0, Lcom/dchoc/hud/HUD;->smInGame:Lcom/dchoc/hud/HUDGame;

    invoke-static {v2}, Lcom/dchoc/idead/Profiler;->startTimer(I)V

    invoke-static {}, Lcom/dchoc/hud/WindowManager;->init()V

    invoke-static {v2}, Lcom/dchoc/idead/Profiler;->stopTimer(I)V

    invoke-static {v5}, Lcom/dchoc/idead/Profiler;->startTimer(I)V

    new-array v0, v4, [Lcom/dchoc/windows/WindowTooltip;

    sput-object v0, Lcom/dchoc/hud/HUD;->smTooltips:[Lcom/dchoc/windows/WindowTooltip;

    move v0, v1

    :goto_0
    sget-object v2, Lcom/dchoc/hud/HUD;->smTooltips:[Lcom/dchoc/windows/WindowTooltip;

    array-length v2, v2

    if-ge v0, v2, :cond_0

    sget-object v2, Lcom/dchoc/hud/HUD;->smTooltips:[Lcom/dchoc/windows/WindowTooltip;

    new-instance v3, Lcom/dchoc/windows/WindowTooltip;

    invoke-direct {v3}, Lcom/dchoc/windows/WindowTooltip;-><init>()V

    aput-object v3, v2, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    sput v1, Lcom/dchoc/hud/HUD;->smTooltipIndex:I

    invoke-static {v5}, Lcom/dchoc/idead/Profiler;->stopTimer(I)V

    invoke-static {v6}, Lcom/dchoc/idead/Profiler;->startTimer(I)V

    invoke-static {}, Lcom/dchoc/hud/HealthBar;->loadAnimations()V

    new-array v0, v4, [Lcom/dchoc/hud/HealthBar;

    sput-object v0, Lcom/dchoc/hud/HUD;->smHealthBars:[Lcom/dchoc/hud/HealthBar;

    move v0, v1

    :goto_1
    sget-object v2, Lcom/dchoc/hud/HUD;->smHealthBars:[Lcom/dchoc/hud/HealthBar;

    array-length v2, v2

    if-ge v0, v2, :cond_1

    sget-object v2, Lcom/dchoc/hud/HUD;->smHealthBars:[Lcom/dchoc/hud/HealthBar;

    new-instance v3, Lcom/dchoc/hud/HealthBar;

    invoke-direct {v3}, Lcom/dchoc/hud/HealthBar;-><init>()V

    aput-object v3, v2, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_1
    sput v1, Lcom/dchoc/hud/HUD;->smHealthBarIndex:I

    invoke-static {v6}, Lcom/dchoc/idead/Profiler;->stopTimer(I)V

    const/16 v0, 0x25

    invoke-static {v0}, Lcom/dchoc/idead/Profiler;->startTimer(I)V

    const/4 v0, 0x1

    invoke-static {v0}, Lcom/dchoc/hud/HUD;->changeState(I)V

    const/16 v0, 0x25

    invoke-static {v0}, Lcom/dchoc/idead/Profiler;->stopTimer(I)V

    return-void
.end method

.method public static initSceneTooltip(Lcom/dchoc/idead/isometric/IsometricObject;Lcom/dchoc/windows/WindowTooltip;Lcom/dchoc/hud/HealthBar;IILjava/lang/String;)V
    .locals 2

    const/4 v1, -0x1

    invoke-virtual {p1, p3}, Lcom/dchoc/windows/WindowTooltip;->setTouchType(I)V

    invoke-virtual {p1, p0}, Lcom/dchoc/windows/WindowTooltip;->initNewTooltip(Lcom/dchoc/idead/isometric/IsometricObject;)V

    if-eq p4, v1, :cond_1

    invoke-static {p4}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/dchoc/windows/WindowTooltip;->addText(Ljava/lang/String;)Z

    const/16 v0, 0x1a

    :goto_0
    if-eq v0, v1, :cond_0

    invoke-virtual {p1, v0, p2, p5}, Lcom/dchoc/windows/WindowTooltip;->setTooltip(ILcom/dchoc/hud/HealthBar;Ljava/lang/String;)V

    :cond_0
    return-void

    :cond_1
    const/16 v0, 0x19

    goto :goto_0
.end method

.method public static initializePayments()V
    .locals 1

    const/16 v0, 0x16

    invoke-static {v0}, Lcom/dchoc/hud/WindowManager;->getWindow(I)Lcom/dchoc/windows/Window;

    move-result-object v0

    check-cast v0, Lcom/dchoc/windows/WindowMarket;

    invoke-virtual {v0}, Lcom/dchoc/windows/WindowMarket;->requestCashAndCoinds()V

    return-void
.end method

.method public static isSceneActive()Z
    .locals 1

    sget-boolean v0, Lcom/dchoc/hud/HUD;->UPDATE_GAME:Z

    return v0
.end method

.method public static isTappedTooltipObject(Lcom/dchoc/idead/isometric/IsometricObject;)Z
    .locals 3

    const/4 v0, 0x1

    invoke-virtual {p0}, Lcom/dchoc/idead/isometric/IsometricObject;->getType()I

    move-result v1

    if-nez v1, :cond_1

    check-cast p0, Lcom/dchoc/idead/objects/ConstructionObject;

    invoke-virtual {p0}, Lcom/dchoc/idead/objects/ConstructionObject;->getState()I

    move-result v1

    if-nez v1, :cond_2

    :cond_0
    :goto_0
    return v0

    :cond_1
    invoke-virtual {p0}, Lcom/dchoc/idead/isometric/IsometricObject;->getType()I

    move-result v1

    const/4 v2, 0x6

    if-ne v1, v2, :cond_2

    check-cast p0, Lcom/dchoc/idead/objects/FarmingObject;

    invoke-virtual {p0}, Lcom/dchoc/idead/objects/FarmingObject;->isGrowing()Z

    move-result v1

    if-nez v1, :cond_0

    :cond_2
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public static logicUpdate(I)V
    .locals 3

    const/4 v1, 0x0

    invoke-static {p0}, Lcom/dchoc/hud/WindowManager;->logicUpdate(I)V

    invoke-static {}, Lcom/dchoc/hud/WindowManager;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2

    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/dchoc/windows/Window;->isModal()Z

    move-result v0

    if-eqz v0, :cond_3

    :cond_0
    sget-object v0, Lcom/dchoc/hud/HUD;->smInGame:Lcom/dchoc/hud/HUDGame;

    invoke-virtual {v0, p0}, Lcom/dchoc/hud/HUDGame;->logicUpdate(I)V

    :goto_1
    move v0, v1

    :goto_2
    sget-object v2, Lcom/dchoc/hud/HUD;->smHealthBars:[Lcom/dchoc/hud/HealthBar;

    array-length v2, v2

    if-ge v0, v2, :cond_4

    sget-object v2, Lcom/dchoc/hud/HUD;->smHealthBars:[Lcom/dchoc/hud/HealthBar;

    aget-object v2, v2, v0

    invoke-virtual {v2}, Lcom/dchoc/hud/HealthBar;->isClosed()Z

    move-result v2

    if-nez v2, :cond_1

    sget-object v2, Lcom/dchoc/hud/HUD;->smHealthBars:[Lcom/dchoc/hud/HealthBar;

    aget-object v2, v2, v0

    invoke-virtual {v2, p0}, Lcom/dchoc/hud/HealthBar;->logicUpdate(I)V

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    :cond_2
    invoke-static {}, Lcom/dchoc/hud/WindowManager;->firstOpenedWindow()Lcom/dchoc/windows/Window;

    move-result-object v0

    goto :goto_0

    :cond_3
    invoke-static {}, Lcom/dchoc/hud/HUD;->getComboMeter()Lcom/dchoc/hud/HUDCombo;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/dchoc/hud/HUDCombo;->logicUpdate(I)V

    goto :goto_1

    :cond_4
    :goto_3
    sget-object v0, Lcom/dchoc/hud/HUD;->smTooltips:[Lcom/dchoc/windows/WindowTooltip;

    array-length v0, v0

    if-ge v1, v0, :cond_6

    sget-object v0, Lcom/dchoc/hud/HUD;->smTooltips:[Lcom/dchoc/windows/WindowTooltip;

    aget-object v0, v0, v1

    invoke-virtual {v0}, Lcom/dchoc/windows/WindowTooltip;->isClosed()Z

    move-result v0

    if-nez v0, :cond_5

    sget-object v0, Lcom/dchoc/hud/HUD;->smTooltips:[Lcom/dchoc/windows/WindowTooltip;

    aget-object v0, v0, v1

    invoke-virtual {v0, p0}, Lcom/dchoc/windows/WindowTooltip;->logicUpdate(I)V

    :cond_5
    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    :cond_6
    return-void
.end method

.method public static openMission(Lcom/dchoc/idead/missions/Mission;)V
    .locals 4

    const/16 v3, 0x17

    const/4 v2, 0x1

    if-nez p0, :cond_0

    :goto_0
    return-void

    :cond_0
    invoke-virtual {p0}, Lcom/dchoc/idead/missions/Mission;->getType()I

    move-result v0

    const/16 v1, 0x95f

    if-ne v0, v1, :cond_1

    invoke-static {v3}, Lcom/dchoc/hud/WindowManager;->getWindow(I)Lcom/dchoc/windows/Window;

    move-result-object v0

    check-cast v0, Lcom/dchoc/windows/WindowSurvivalTip;

    invoke-virtual {v0, p0}, Lcom/dchoc/windows/WindowSurvivalTip;->setOptions(Lcom/dchoc/idead/missions/Mission;)V

    invoke-static {v3}, Lcom/dchoc/hud/WindowManager;->openWindow(I)V

    :goto_1
    const/16 v0, 0xb4f

    invoke-virtual {p0}, Lcom/dchoc/idead/missions/Mission;->getID()I

    move-result v1

    invoke-static {v0, v1, v2}, Lcom/dchoc/idead/missions/MissionManager;->updateCounter(III)V

    goto :goto_0

    :cond_1
    invoke-static {v2}, Lcom/dchoc/hud/WindowManager;->getWindow(I)Lcom/dchoc/windows/Window;

    move-result-object v0

    check-cast v0, Lcom/dchoc/windows/WindowMission;

    invoke-virtual {v0, p0}, Lcom/dchoc/windows/WindowMission;->setMission(Lcom/dchoc/idead/missions/Mission;)V

    invoke-static {v2}, Lcom/dchoc/hud/WindowManager;->openWindow(I)V

    goto :goto_1
.end method

.method public static pointerEvent(Lcom/dchoc/idead/touch/TouchEvent;)V
    .locals 3

    const/4 v0, 0x1

    const/4 v1, 0x0

    invoke-static {p0}, Lcom/dchoc/hud/HUD;->checkTooltipClose(Lcom/dchoc/idead/touch/TouchEvent;)V

    invoke-virtual {p0}, Lcom/dchoc/idead/touch/TouchEvent;->getType()I

    move-result v2

    if-nez v2, :cond_2

    invoke-static {v0}, Lcom/dchoc/windows/WindowTooltip;->enableTooltips(Z)V

    :cond_0
    :goto_0
    const/16 v2, 0x9

    invoke-static {v2}, Lcom/dchoc/hud/WindowManager;->isNPCDialogOpen(I)Z

    move-result v2

    if-eqz v2, :cond_3

    sget-object v0, Lcom/dchoc/hud/HUD;->smInGame:Lcom/dchoc/hud/HUDGame;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDGame;->getPaperDoll()Lcom/dchoc/hud/HUDPaperDoll;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/dchoc/hud/HUDPaperDoll;->pointerEventProfile(Lcom/dchoc/idead/touch/TouchEvent;)V

    :cond_1
    :goto_1
    return-void

    :cond_2
    invoke-virtual {p0}, Lcom/dchoc/idead/touch/TouchEvent;->getType()I

    move-result v2

    if-ne v2, v0, :cond_0

    invoke-static {v1}, Lcom/dchoc/windows/WindowTooltip;->enableTooltips(Z)V

    goto :goto_0

    :cond_3
    invoke-static {p0}, Lcom/dchoc/hud/WindowManager;->pointerEvent(Lcom/dchoc/idead/touch/TouchEvent;)Z

    move-result v2

    if-nez v2, :cond_4

    move v0, v1

    :cond_4
    invoke-static {}, Lcom/dchoc/idead/tutorial/TutorialFlow;->isCompleted()Z

    move-result v2

    if-nez v2, :cond_5

    :goto_2
    if-eqz v1, :cond_1

    sget-object v0, Lcom/dchoc/hud/HUD;->smInGame:Lcom/dchoc/hud/HUDGame;

    invoke-virtual {v0, p0}, Lcom/dchoc/hud/HUDGame;->pointerEvent(Lcom/dchoc/idead/touch/TouchEvent;)V

    goto :goto_1

    :cond_5
    move v1, v0

    goto :goto_2
.end method

.method public static resetState()V
    .locals 1

    sget-object v0, Lcom/dchoc/hud/HUD;->smInGame:Lcom/dchoc/hud/HUDGame;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/dchoc/hud/HUD;->smInGame:Lcom/dchoc/hud/HUDGame;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDGame;->resetState()V

    :cond_0
    return-void
.end method

.method public static showVisitNeighbor(Ljava/lang/String;IIII)V
    .locals 2

    const/16 v1, 0x8

    invoke-static {v1}, Lcom/dchoc/hud/WindowManager;->getWindow(I)Lcom/dchoc/windows/Window;

    move-result-object v0

    check-cast v0, Lcom/dchoc/windows/WindowVisitNeighbor;

    invoke-virtual {v0, p0}, Lcom/dchoc/windows/WindowVisitNeighbor;->setNeighborName(Ljava/lang/String;)V

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/dchoc/windows/WindowVisitNeighbor;->setRewards(IIII)V

    invoke-static {v1}, Lcom/dchoc/hud/WindowManager;->openWindow(I)V

    return-void
.end method

.method public static updateHealthBarAtActionStart(Lcom/dchoc/idead/isometric/IsometricObject;)V
    .locals 2

    const/4 v0, 0x0

    :goto_0
    sget-object v1, Lcom/dchoc/hud/HUD;->smHealthBars:[Lcom/dchoc/hud/HealthBar;

    array-length v1, v1

    if-ge v0, v1, :cond_0

    sget-object v1, Lcom/dchoc/hud/HUD;->smHealthBars:[Lcom/dchoc/hud/HealthBar;

    aget-object v1, v1, v0

    invoke-virtual {v1}, Lcom/dchoc/hud/HealthBar;->isClosed()Z

    move-result v1

    if-nez v1, :cond_1

    sget-object v1, Lcom/dchoc/hud/HUD;->smHealthBars:[Lcom/dchoc/hud/HealthBar;

    aget-object v1, v1, v0

    invoke-virtual {v1, p0}, Lcom/dchoc/hud/HealthBar;->updateAtActionStart(Lcom/dchoc/idead/isometric/IsometricObject;)Z

    move-result v1

    if-eqz v1, :cond_1

    :cond_0
    return-void

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method
