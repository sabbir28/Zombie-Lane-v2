.class public final Lcom/dchoc/windows/WindowMissionList;
.super Lcom/dchoc/windows/Window;


# static fields
.field public static smMissionsList:Lcom/dchoc/hud/HUDTouchArea;

.field public static smRect:Lcom/dchoc/hud/RoundRectangle;

.field public static smTitle:Lcom/dchoc/hud/HUDAutoTextField;


# direct methods
.method public constructor <init>()V
    .locals 7

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-direct {p0}, Lcom/dchoc/windows/Window;-><init>()V

    const v0, 0x13a80

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/windows/WindowMissionList;->mBackground:Lcom/dchoc/spriteobject/SpriteObject;

    const v0, 0x13b18

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/windows/WindowMissionList;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {p0}, Lcom/dchoc/windows/WindowMissionList;->initCollisions()V

    const v0, 0x9c40

    invoke-virtual {p0, v0}, Lcom/dchoc/windows/WindowMissionList;->constructCloseButton(I)V

    new-instance v0, Lcom/dchoc/hud/RoundRectangle;

    invoke-direct {v0, v1}, Lcom/dchoc/hud/RoundRectangle;-><init>(I)V

    sput-object v0, Lcom/dchoc/windows/WindowMissionList;->smRect:Lcom/dchoc/hud/RoundRectangle;

    sget-object v0, Lcom/dchoc/windows/WindowMissionList;->smRect:Lcom/dchoc/hud/RoundRectangle;

    iget-object v3, p0, Lcom/dchoc/windows/WindowMissionList;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v3, v2}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/dchoc/hud/RoundRectangle;->setSizes(Lcom/dchoc/spriteobject/CollisionBox;)V

    new-instance v0, Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v3, p0, Lcom/dchoc/windows/WindowMissionList;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/4 v4, 0x2

    invoke-virtual {v3, v4}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v3

    invoke-direct {v0, v3}, Lcom/dchoc/hud/HUDAutoTextField;-><init>(Lcom/dchoc/spriteobject/CollisionBox;)V

    sput-object v0, Lcom/dchoc/windows/WindowMissionList;->smTitle:Lcom/dchoc/hud/HUDAutoTextField;

    sget-object v0, Lcom/dchoc/windows/WindowMissionList;->smTitle:Lcom/dchoc/hud/HUDAutoTextField;

    const/16 v3, 0xa76

    const/4 v4, 0x5

    invoke-virtual {v0, v3, v4}, Lcom/dchoc/hud/HUDAutoTextField;->setText(II)V

    sget-object v0, Lcom/dchoc/windows/WindowMissionList;->smTitle:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v2, v2}, Lcom/dchoc/hud/HUDAutoTextField;->setCentered(ZZ)V

    new-instance v0, Lcom/dchoc/hud/HUDTouchArea;

    iget-object v3, p0, Lcom/dchoc/windows/WindowMissionList;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/4 v4, 0x3

    invoke-virtual {v3, v4}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v4

    new-instance v5, Ljava/util/Vector;

    invoke-direct {v5}, Ljava/util/Vector;-><init>()V

    move v3, v2

    move v6, v1

    invoke-direct/range {v0 .. v6}, Lcom/dchoc/hud/HUDTouchArea;-><init>(ZZZLcom/dchoc/spriteobject/CollisionBox;Ljava/util/Vector;Z)V

    sput-object v0, Lcom/dchoc/windows/WindowMissionList;->smMissionsList:Lcom/dchoc/hud/HUDTouchArea;

    sget-object v0, Lcom/dchoc/windows/WindowMissionList;->smMissionsList:Lcom/dchoc/hud/HUDTouchArea;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDTouchArea;->setScrollbar(Z)V

    sget-object v0, Lcom/dchoc/windows/WindowMissionList;->smMissionsList:Lcom/dchoc/hud/HUDTouchArea;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDTouchArea;->setFadingBorder(Z)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowMissionList;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v1, p0, Lcom/dchoc/windows/WindowMissionList;->mButtonClose:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowMissionList;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowMissionList;->smRect:Lcom/dchoc/hud/RoundRectangle;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowMissionList;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowMissionList;->smTitle:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowMissionList;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowMissionList;->smMissionsList:Lcom/dchoc/hud/HUDTouchArea;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    return-void
.end method


# virtual methods
.method public addMission(Lcom/dchoc/idead/missions/Mission;)V
    .locals 2

    new-instance v0, Lcom/dchoc/hud/HUDItemMissionSlot;

    invoke-direct {v0, p1}, Lcom/dchoc/hud/HUDItemMissionSlot;-><init>(Lcom/dchoc/idead/missions/Mission;)V

    sget-object v1, Lcom/dchoc/windows/WindowMissionList;->smMissionsList:Lcom/dchoc/hud/HUDTouchArea;

    invoke-virtual {v1, v0}, Lcom/dchoc/hud/HUDTouchArea;->addItem(Lcom/dchoc/hud/HUDItem;)V

    return-void
.end method

.method public open()V
    .locals 1

    invoke-super {p0}, Lcom/dchoc/windows/Window;->open()V

    sget-object v0, Lcom/dchoc/windows/WindowMissionList;->smMissionsList:Lcom/dchoc/hud/HUDTouchArea;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDTouchArea;->resetPosition()V

    return-void
.end method

.method public removeMission(Lcom/dchoc/idead/missions/Mission;)V
    .locals 4

    sget-object v0, Lcom/dchoc/windows/WindowMissionList;->smMissionsList:Lcom/dchoc/hud/HUDTouchArea;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDTouchArea;->getItems()Ljava/util/Vector;

    move-result-object v2

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    invoke-virtual {v2}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_0

    invoke-virtual {v2, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/hud/HUDItemMissionSlot;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDItemMissionSlot;->getMission()Lcom/dchoc/idead/missions/Mission;

    move-result-object v3

    if-ne v3, p1, :cond_1

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDItemMissionSlot;->freeImages()V

    sget-object v1, Lcom/dchoc/windows/WindowMissionList;->smMissionsList:Lcom/dchoc/hud/HUDTouchArea;

    invoke-virtual {v1, v0}, Lcom/dchoc/hud/HUDTouchArea;->removeItem(Lcom/dchoc/hud/HUDItem;)V

    :cond_0
    return-void

    :cond_1
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0
.end method
