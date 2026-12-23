.class public final Lcom/dchoc/hud/HUDMissions;
.super Lcom/dchoc/hud/HUDObject;


# static fields
.field private static NUMBER_OF_ICONS:I

.field private static smIcons:Ljava/util/Vector;

.field private static smLayout:Lcom/dchoc/spriteobject/SpriteObject;


# instance fields
.field private mShowWindow:Lcom/dchoc/hud/HUDMissionIcon;


# direct methods
.method public constructor <init>()V
    .locals 6

    const/4 v3, 0x6

    const/4 v5, 0x1

    const/4 v4, 0x0

    const/4 v0, -0x1

    invoke-direct {p0, v0}, Lcom/dchoc/hud/HUDObject;-><init>(B)V

    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0, v3}, Ljava/util/Vector;-><init>(I)V

    sput-object v0, Lcom/dchoc/hud/HUDMissions;->smIcons:Ljava/util/Vector;

    const v0, 0x100cf

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    sput-object v0, Lcom/dchoc/hud/HUDMissions;->smLayout:Lcom/dchoc/spriteobject/SpriteObject;

    const v0, 0x10019

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    invoke-virtual {v0, v5}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v1

    invoke-virtual {v0, v5}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v0

    mul-int/lit8 v0, v0, 0x3

    div-int/lit8 v0, v0, 0x2

    add-int/2addr v0, v1

    const v1, 0x10074

    invoke-static {v1}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v1

    const v2, 0x10342

    invoke-static {v2}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v2

    invoke-virtual {v1, v3}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v1

    invoke-virtual {v2, v4}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v2

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    move-result v3

    add-int/2addr v1, v3

    add-int/2addr v1, v2

    sub-int/2addr v1, v0

    sget-object v2, Lcom/dchoc/hud/HUDMissions;->smLayout:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v2, v4}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v2

    invoke-virtual {p0, v4, v0, v2, v1}, Lcom/dchoc/hud/HUDMissions;->setSizes(IIII)V

    sget-object v0, Lcom/dchoc/hud/HUDMissions;->smLayout:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, v4}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v0

    div-int v0, v1, v0

    sput v0, Lcom/dchoc/hud/HUDMissions;->NUMBER_OF_ICONS:I

    new-instance v0, Lcom/dchoc/hud/HUDMissionIcon;

    invoke-direct {v0}, Lcom/dchoc/hud/HUDMissionIcon;-><init>()V

    iput-object v0, p0, Lcom/dchoc/hud/HUDMissions;->mShowWindow:Lcom/dchoc/hud/HUDMissionIcon;

    iget-object v0, p0, Lcom/dchoc/hud/HUDMissions;->mShowWindow:Lcom/dchoc/hud/HUDMissionIcon;

    invoke-virtual {v0, v5}, Lcom/dchoc/hud/HUDMissionIcon;->setExpandable(Z)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDMissions;->mShowWindow:Lcom/dchoc/hud/HUDMissionIcon;

    invoke-virtual {v0, v4}, Lcom/dchoc/hud/HUDMissionIcon;->setVisible(Z)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDMissions;->mShowWindow:Lcom/dchoc/hud/HUDMissionIcon;

    sget-object v1, Lcom/dchoc/hud/HUDMissions;->smLayout:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v1, v4}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v1

    sget v2, Lcom/dchoc/hud/HUDMissions;->NUMBER_OF_ICONS:I

    add-int/lit8 v2, v2, -0x1

    mul-int/2addr v1, v2

    invoke-virtual {v0, v4, v1}, Lcom/dchoc/hud/HUDMissionIcon;->setPosition(II)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDMissions;->mShowWindow:Lcom/dchoc/hud/HUDMissionIcon;

    invoke-virtual {v0, p0}, Lcom/dchoc/hud/HUDMissionIcon;->setParent(Lcom/dchoc/hud/HUDObject;)V

    return-void
.end method

.method private calculatePositions()V
    .locals 6

    const/4 v1, 0x1

    const/4 v2, 0x0

    iget-object v3, p0, Lcom/dchoc/hud/HUDMissions;->mShowWindow:Lcom/dchoc/hud/HUDMissionIcon;

    sget-object v0, Lcom/dchoc/hud/HUDMissions;->smIcons:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    sget v4, Lcom/dchoc/hud/HUDMissions;->NUMBER_OF_ICONS:I

    if-le v0, v4, :cond_1

    move v0, v1

    :goto_0
    invoke-virtual {v3, v0}, Lcom/dchoc/hud/HUDMissionIcon;->setVisible(Z)V

    move v3, v2

    :goto_1
    sget-object v0, Lcom/dchoc/hud/HUDMissions;->smIcons:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v3, v0, :cond_3

    sget-object v0, Lcom/dchoc/hud/HUDMissions;->smIcons:Ljava/util/Vector;

    invoke-virtual {v0, v3}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/hud/HUDMissionIcon;

    sget-object v4, Lcom/dchoc/hud/HUDMissions;->smLayout:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v4, v2}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v4

    invoke-virtual {v4}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v4

    mul-int/2addr v4, v3

    invoke-virtual {v0, v2, v4}, Lcom/dchoc/hud/HUDMissionIcon;->setPosition(II)V

    sget v4, Lcom/dchoc/hud/HUDMissions;->NUMBER_OF_ICONS:I

    add-int/lit8 v4, v4, -0x1

    if-gt v3, v4, :cond_2

    sget v4, Lcom/dchoc/hud/HUDMissions;->NUMBER_OF_ICONS:I

    add-int/lit8 v4, v4, -0x2

    if-le v3, v4, :cond_0

    sget-object v4, Lcom/dchoc/hud/HUDMissions;->smIcons:Ljava/util/Vector;

    invoke-virtual {v4}, Ljava/util/Vector;->size()I

    move-result v4

    sget v5, Lcom/dchoc/hud/HUDMissions;->NUMBER_OF_ICONS:I

    if-gt v4, v5, :cond_2

    :cond_0
    move v4, v1

    :goto_2
    invoke-virtual {v0, v4}, Lcom/dchoc/hud/HUDMissionIcon;->setVisible(Z)V

    add-int/lit8 v0, v3, 0x1

    move v3, v0

    goto :goto_1

    :cond_1
    move v0, v2

    goto :goto_0

    :cond_2
    move v4, v2

    goto :goto_2

    :cond_3
    return-void
.end method


# virtual methods
.method public addMission(Lcom/dchoc/idead/missions/Mission;)V
    .locals 3

    new-instance v0, Lcom/dchoc/hud/HUDMissionIcon;

    invoke-direct {v0}, Lcom/dchoc/hud/HUDMissionIcon;-><init>()V

    invoke-virtual {v0, p1}, Lcom/dchoc/hud/HUDMissionIcon;->setOptions(Lcom/dchoc/idead/missions/Mission;)V

    invoke-virtual {v0, p0}, Lcom/dchoc/hud/HUDMissionIcon;->setParent(Lcom/dchoc/hud/HUDObject;)V

    sget-object v1, Lcom/dchoc/hud/HUDMissions;->smIcons:Ljava/util/Vector;

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2}, Ljava/util/Vector;->insertElementAt(Ljava/lang/Object;I)V

    invoke-direct {p0}, Lcom/dchoc/hud/HUDMissions;->calculatePositions()V

    const/16 v0, 0x1a

    invoke-static {v0}, Lcom/dchoc/hud/WindowManager;->getWindow(I)Lcom/dchoc/windows/Window;

    move-result-object v0

    check-cast v0, Lcom/dchoc/windows/WindowMissionList;

    invoke-virtual {v0, p1}, Lcom/dchoc/windows/WindowMissionList;->addMission(Lcom/dchoc/idead/missions/Mission;)V

    return-void
.end method

.method public callback(I)V
    .locals 0

    return-void
.end method

.method public draw()V
    .locals 2

    invoke-virtual {p0}, Lcom/dchoc/hud/HUDMissions;->isVisible()Z

    move-result v0

    if-nez v0, :cond_0

    :goto_0
    return-void

    :cond_0
    const/4 v0, 0x0

    move v1, v0

    :goto_1
    sget-object v0, Lcom/dchoc/hud/HUDMissions;->smIcons:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_1

    sget-object v0, Lcom/dchoc/hud/HUDMissions;->smIcons:Ljava/util/Vector;

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/hud/HUDMissionIcon;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDMissionIcon;->draw()V

    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_1

    :cond_1
    iget-object v0, p0, Lcom/dchoc/hud/HUDMissions;->mShowWindow:Lcom/dchoc/hud/HUDMissionIcon;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDMissionIcon;->draw()V

    invoke-virtual {p0}, Lcom/dchoc/hud/HUDMissions;->drawDebug()V

    goto :goto_0
.end method

.method public getMissions()Ljava/util/Vector;
    .locals 1

    sget-object v0, Lcom/dchoc/hud/HUDMissions;->smIcons:Ljava/util/Vector;

    return-object v0
.end method

.method public logicUpdate(I)V
    .locals 2

    invoke-virtual {p0}, Lcom/dchoc/hud/HUDMissions;->isVisible()Z

    move-result v0

    if-nez v0, :cond_0

    :goto_0
    return-void

    :cond_0
    const/4 v0, 0x0

    move v1, v0

    :goto_1
    sget-object v0, Lcom/dchoc/hud/HUDMissions;->smIcons:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_1

    sget-object v0, Lcom/dchoc/hud/HUDMissions;->smIcons:Ljava/util/Vector;

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/hud/HUDMissionIcon;

    invoke-virtual {v0, p1}, Lcom/dchoc/hud/HUDMissionIcon;->logicUpdate(I)V

    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_1

    :cond_1
    iget-object v0, p0, Lcom/dchoc/hud/HUDMissions;->mShowWindow:Lcom/dchoc/hud/HUDMissionIcon;

    invoke-virtual {v0, p1}, Lcom/dchoc/hud/HUDMissionIcon;->logicUpdate(I)V

    goto :goto_0
.end method

.method public pointerEvent(Lcom/dchoc/idead/touch/TouchEvent;)V
    .locals 2

    invoke-virtual {p0}, Lcom/dchoc/hud/HUDMissions;->isVisible()Z

    move-result v0

    if-nez v0, :cond_0

    :goto_0
    return-void

    :cond_0
    const/4 v0, 0x0

    move v1, v0

    :goto_1
    sget-object v0, Lcom/dchoc/hud/HUDMissions;->smIcons:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_1

    sget-object v0, Lcom/dchoc/hud/HUDMissions;->smIcons:Ljava/util/Vector;

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/hud/HUDMissionIcon;

    invoke-virtual {v0, p1}, Lcom/dchoc/hud/HUDMissionIcon;->pointerEvent(Lcom/dchoc/idead/touch/TouchEvent;)V

    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_1

    :cond_1
    iget-object v0, p0, Lcom/dchoc/hud/HUDMissions;->mShowWindow:Lcom/dchoc/hud/HUDMissionIcon;

    invoke-virtual {v0, p1}, Lcom/dchoc/hud/HUDMissionIcon;->pointerEvent(Lcom/dchoc/idead/touch/TouchEvent;)V

    goto :goto_0
.end method

.method public removeMission(Lcom/dchoc/idead/missions/Mission;)V
    .locals 2

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    sget-object v0, Lcom/dchoc/hud/HUDMissions;->smIcons:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_0

    sget-object v0, Lcom/dchoc/hud/HUDMissions;->smIcons:Ljava/util/Vector;

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/hud/HUDMissionIcon;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDMissionIcon;->getMission()Lcom/dchoc/idead/missions/Mission;

    move-result-object v0

    if-ne v0, p1, :cond_1

    sget-object v0, Lcom/dchoc/hud/HUDMissions;->smIcons:Ljava/util/Vector;

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/hud/HUDMissionIcon;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDMissionIcon;->freeImages()V

    sget-object v0, Lcom/dchoc/hud/HUDMissions;->smIcons:Ljava/util/Vector;

    invoke-virtual {v0, v1}, Ljava/util/Vector;->removeElementAt(I)V

    :cond_0
    invoke-direct {p0}, Lcom/dchoc/hud/HUDMissions;->calculatePositions()V

    const/16 v0, 0x1a

    invoke-static {v0}, Lcom/dchoc/hud/WindowManager;->getWindow(I)Lcom/dchoc/windows/Window;

    move-result-object v0

    check-cast v0, Lcom/dchoc/windows/WindowMissionList;

    invoke-virtual {v0, p1}, Lcom/dchoc/windows/WindowMissionList;->removeMission(Lcom/dchoc/idead/missions/Mission;)V

    return-void

    :cond_1
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0
.end method
