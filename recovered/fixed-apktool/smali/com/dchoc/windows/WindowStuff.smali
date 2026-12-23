.class public final Lcom/dchoc/windows/WindowStuff;
.super Lcom/dchoc/windows/Window;


# static fields
.field private static TAB_NAMES:[Ljava/lang/String;

.field private static smAchievementsArea:Lcom/dchoc/hud/HUDTouchArea;

.field private static smAchievementsLocked:Lcom/dchoc/hud/HUDAutoTextField;

.field private static smCollectionsArea:Lcom/dchoc/hud/HUDTouchArea;

.field private static smCurrencyCash:Lcom/dchoc/hud/HUDCounter;

.field private static smCurrencyCoins:Lcom/dchoc/hud/HUDCounter;

.field private static smInventoryArea:Lcom/dchoc/hud/HUDTouchArea;

.field private static smPages:[Lcom/dchoc/hud/HUDTab;

.field private static smSurvivalTipsArea:Lcom/dchoc/hud/HUDTouchArea;

.field private static smTitle:Lcom/dchoc/hud/HUDAutoTextField;

.field private static smYellowBackground:Lcom/dchoc/hud/RoundRectangle;


# instance fields
.field private mActiveAreaName:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    const/4 v0, 0x4

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "Inventory"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "collections"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "Survival"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string v2, "Achievements"

    aput-object v2, v0, v1

    sput-object v0, Lcom/dchoc/windows/WindowStuff;->TAB_NAMES:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 12

    const/4 v11, 0x3

    const/4 v10, 0x2

    const/4 v9, 0x7

    const/4 v2, 0x0

    const/4 v1, 0x1

    invoke-direct {p0}, Lcom/dchoc/windows/Window;-><init>()V

    const-string v0, "main_view"

    iput-object v0, p0, Lcom/dchoc/windows/WindowStuff;->mActiveAreaName:Ljava/lang/String;

    const v0, 0x13932

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/windows/WindowStuff;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const v0, 0x13906

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/windows/WindowStuff;->mBackground:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {p0}, Lcom/dchoc/windows/WindowStuff;->initCollisions()V

    const v0, 0x84d0

    invoke-virtual {p0, v0}, Lcom/dchoc/windows/WindowStuff;->constructCloseButton(I)V

    new-instance v0, Lcom/dchoc/hud/HUDAutoTextField;

    const/16 v3, 0x1e

    invoke-virtual {p0, v3}, Lcom/dchoc/windows/WindowStuff;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v3

    invoke-direct {v0, v3}, Lcom/dchoc/hud/HUDAutoTextField;-><init>(Lcom/dchoc/spriteobject/CollisionBox;)V

    sput-object v0, Lcom/dchoc/windows/WindowStuff;->smTitle:Lcom/dchoc/hud/HUDAutoTextField;

    sget-object v0, Lcom/dchoc/windows/WindowStuff;->smTitle:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v1, v1}, Lcom/dchoc/hud/HUDAutoTextField;->setCentered(ZZ)V

    sget-object v0, Lcom/dchoc/windows/WindowStuff;->smTitle:Lcom/dchoc/hud/HUDAutoTextField;

    const/16 v3, 0x12

    const/4 v4, 0x5

    invoke-virtual {v0, v3, v4}, Lcom/dchoc/hud/HUDAutoTextField;->setText(II)V

    new-instance v0, Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v3, p0, Lcom/dchoc/windows/WindowStuff;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v4, 0x3c

    invoke-virtual {v3, v4}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v3

    invoke-direct {v0, v3}, Lcom/dchoc/hud/HUDAutoTextField;-><init>(Lcom/dchoc/spriteobject/CollisionBox;)V

    sput-object v0, Lcom/dchoc/windows/WindowStuff;->smAchievementsLocked:Lcom/dchoc/hud/HUDAutoTextField;

    sget-object v0, Lcom/dchoc/windows/WindowStuff;->smAchievementsLocked:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v1, v1}, Lcom/dchoc/hud/HUDAutoTextField;->setCentered(ZZ)V

    sget-object v0, Lcom/dchoc/windows/WindowStuff;->smAchievementsLocked:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDAutoTextField;->setSplitUsingWidth(Z)V

    sget-object v0, Lcom/dchoc/windows/WindowStuff;->smAchievementsLocked:Lcom/dchoc/hud/HUDAutoTextField;

    const/16 v3, 0x699

    const/4 v4, 0x5

    invoke-virtual {v0, v3, v4}, Lcom/dchoc/hud/HUDAutoTextField;->setText(II)V

    new-instance v0, Lcom/dchoc/hud/HUDCounter;

    const v3, 0x10498

    iget-object v4, p0, Lcom/dchoc/windows/WindowStuff;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v5, 0x15

    invoke-virtual {v4, v5}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v4

    invoke-direct {v0, v1, v3, v4}, Lcom/dchoc/hud/HUDCounter;-><init>(IILcom/dchoc/spriteobject/CollisionBox;)V

    sput-object v0, Lcom/dchoc/windows/WindowStuff;->smCurrencyCash:Lcom/dchoc/hud/HUDCounter;

    new-instance v0, Lcom/dchoc/hud/HUDCounter;

    const v3, 0x1046f

    iget-object v4, p0, Lcom/dchoc/windows/WindowStuff;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v5, 0x16

    invoke-virtual {v4, v5}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v4

    invoke-direct {v0, v2, v3, v4}, Lcom/dchoc/hud/HUDCounter;-><init>(IILcom/dchoc/spriteobject/CollisionBox;)V

    sput-object v0, Lcom/dchoc/windows/WindowStuff;->smCurrencyCoins:Lcom/dchoc/hud/HUDCounter;

    new-instance v0, Lcom/dchoc/hud/RoundRectangle;

    invoke-direct {v0, v2}, Lcom/dchoc/hud/RoundRectangle;-><init>(I)V

    sput-object v0, Lcom/dchoc/windows/WindowStuff;->smYellowBackground:Lcom/dchoc/hud/RoundRectangle;

    sget-object v0, Lcom/dchoc/windows/WindowStuff;->smYellowBackground:Lcom/dchoc/hud/RoundRectangle;

    iget-object v3, p0, Lcom/dchoc/windows/WindowStuff;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/4 v4, 0x6

    invoke-virtual {v3, v4}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/dchoc/hud/RoundRectangle;->setSizes(Lcom/dchoc/spriteobject/CollisionBox;)V

    const/4 v0, 0x4

    new-array v0, v0, [Lcom/dchoc/hud/HUDTab;

    new-instance v3, Lcom/dchoc/hud/HUDTab;

    const/16 v4, 0x3e8

    iget-object v5, p0, Lcom/dchoc/windows/WindowStuff;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v6, 0xc

    invoke-virtual {v5, v6}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v5

    iget-object v6, p0, Lcom/dchoc/windows/WindowStuff;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v7, 0x8

    invoke-virtual {v6, v7}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v6

    const/16 v7, 0x694

    invoke-direct {v3, v4, v5, v6, v7}, Lcom/dchoc/hud/HUDTab;-><init>(ILcom/dchoc/spriteobject/CollisionBox;Lcom/dchoc/spriteobject/CollisionBox;I)V

    aput-object v3, v0, v2

    new-instance v3, Lcom/dchoc/hud/HUDTab;

    const/16 v4, 0x3e9

    iget-object v5, p0, Lcom/dchoc/windows/WindowStuff;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v6, 0xd

    invoke-virtual {v5, v6}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v5

    iget-object v6, p0, Lcom/dchoc/windows/WindowStuff;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v7, 0x9

    invoke-virtual {v6, v7}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v6

    const/16 v7, 0x695

    invoke-direct {v3, v4, v5, v6, v7}, Lcom/dchoc/hud/HUDTab;-><init>(ILcom/dchoc/spriteobject/CollisionBox;Lcom/dchoc/spriteobject/CollisionBox;I)V

    aput-object v3, v0, v1

    new-instance v3, Lcom/dchoc/hud/HUDTab;

    const/16 v4, 0x3ea

    iget-object v5, p0, Lcom/dchoc/windows/WindowStuff;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v6, 0xe

    invoke-virtual {v5, v6}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v5

    iget-object v6, p0, Lcom/dchoc/windows/WindowStuff;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v7, 0xa

    invoke-virtual {v6, v7}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v6

    const/16 v7, 0x696

    invoke-direct {v3, v4, v5, v6, v7}, Lcom/dchoc/hud/HUDTab;-><init>(ILcom/dchoc/spriteobject/CollisionBox;Lcom/dchoc/spriteobject/CollisionBox;I)V

    aput-object v3, v0, v10

    new-instance v3, Lcom/dchoc/hud/HUDTab;

    const/16 v4, 0x3eb

    iget-object v5, p0, Lcom/dchoc/windows/WindowStuff;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v6, 0xf

    invoke-virtual {v5, v6}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v5

    iget-object v6, p0, Lcom/dchoc/windows/WindowStuff;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v7, 0xb

    invoke-virtual {v6, v7}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v6

    const/16 v7, 0x69a

    invoke-direct {v3, v4, v5, v6, v7}, Lcom/dchoc/hud/HUDTab;-><init>(ILcom/dchoc/spriteobject/CollisionBox;Lcom/dchoc/spriteobject/CollisionBox;I)V

    aput-object v3, v0, v11

    sput-object v0, Lcom/dchoc/windows/WindowStuff;->smPages:[Lcom/dchoc/hud/HUDTab;

    move v0, v2

    :goto_0
    sget-object v3, Lcom/dchoc/windows/WindowStuff;->smPages:[Lcom/dchoc/hud/HUDTab;

    array-length v3, v3

    if-ge v0, v3, :cond_0

    sget-object v3, Lcom/dchoc/windows/WindowStuff;->smPages:[Lcom/dchoc/hud/HUDTab;

    aget-object v3, v3, v0

    sget-object v4, Lcom/dchoc/windows/WindowStuff;->smPages:[Lcom/dchoc/hud/HUDTab;

    invoke-virtual {v3, v4}, Lcom/dchoc/hud/HUDTab;->setNeighbors([Lcom/dchoc/hud/HUDTab;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    new-instance v5, Ljava/util/Vector;

    sget-object v0, Lcom/dchoc/idead/items/ItemManager;->smCollections:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    invoke-direct {v5, v0}, Ljava/util/Vector;-><init>(I)V

    move v3, v2

    :goto_1
    sget-object v0, Lcom/dchoc/idead/items/ItemManager;->smCollections:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v3, v0, :cond_1

    sget-object v0, Lcom/dchoc/idead/items/ItemManager;->smCollections:Ljava/util/Vector;

    invoke-virtual {v0, v3}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/items/Collection;

    new-instance v4, Lcom/dchoc/hud/HUDItemCollection;

    invoke-direct {v4, v0}, Lcom/dchoc/hud/HUDItemCollection;-><init>(Lcom/dchoc/idead/items/Collection;)V

    invoke-virtual {v5, v4}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    add-int/lit8 v0, v3, 0x1

    move v3, v0

    goto :goto_1

    :cond_1
    new-instance v0, Lcom/dchoc/hud/HUDTouchArea;

    iget-object v3, p0, Lcom/dchoc/windows/WindowStuff;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v3, v9}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v4

    move v3, v1

    move v6, v1

    invoke-direct/range {v0 .. v6}, Lcom/dchoc/hud/HUDTouchArea;-><init>(ZZZLcom/dchoc/spriteobject/CollisionBox;Ljava/util/Vector;Z)V

    sput-object v0, Lcom/dchoc/windows/WindowStuff;->smCollectionsArea:Lcom/dchoc/hud/HUDTouchArea;

    sget-object v0, Lcom/dchoc/windows/WindowStuff;->smCollectionsArea:Lcom/dchoc/hud/HUDTouchArea;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDTouchArea;->setScrollbar(Z)V

    new-instance v5, Ljava/util/Vector;

    invoke-static {}, Lcom/dchoc/idead/missions/MissionManager;->getAchivements()Ljava/util/Vector;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    invoke-direct {v5, v0}, Ljava/util/Vector;-><init>(I)V

    move v3, v2

    :goto_2
    invoke-static {}, Lcom/dchoc/idead/missions/MissionManager;->getAchivements()Ljava/util/Vector;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v3, v0, :cond_2

    invoke-static {}, Lcom/dchoc/idead/missions/MissionManager;->getAchivements()Ljava/util/Vector;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/missions/Achievement;

    new-instance v4, Lcom/dchoc/hud/HUDItemAchievement;

    invoke-direct {v4, v0}, Lcom/dchoc/hud/HUDItemAchievement;-><init>(Lcom/dchoc/idead/missions/Achievement;)V

    invoke-virtual {v5, v4}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    add-int/lit8 v0, v3, 0x1

    move v3, v0

    goto :goto_2

    :cond_2
    new-instance v0, Lcom/dchoc/hud/HUDTouchArea;

    iget-object v3, p0, Lcom/dchoc/windows/WindowStuff;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v3, v9}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v4

    move v3, v1

    move v6, v1

    invoke-direct/range {v0 .. v6}, Lcom/dchoc/hud/HUDTouchArea;-><init>(ZZZLcom/dchoc/spriteobject/CollisionBox;Ljava/util/Vector;Z)V

    sput-object v0, Lcom/dchoc/windows/WindowStuff;->smAchievementsArea:Lcom/dchoc/hud/HUDTouchArea;

    sget-object v0, Lcom/dchoc/windows/WindowStuff;->smAchievementsArea:Lcom/dchoc/hud/HUDTouchArea;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDTouchArea;->setScrollbar(Z)V

    invoke-static {}, Lcom/dchoc/idead/missions/MissionManager;->getSurvivalTips()Ljava/util/Vector;

    move-result-object v4

    new-instance v8, Ljava/util/Vector;

    invoke-virtual {v4}, Ljava/util/Vector;->size()I

    move-result v0

    invoke-direct {v8, v0}, Ljava/util/Vector;-><init>(I)V

    move v3, v2

    :goto_3
    invoke-virtual {v4}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v3, v0, :cond_3

    invoke-virtual {v4, v3}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/missions/Mission;

    new-instance v5, Lcom/dchoc/hud/HUDItemSurvivalTip;

    add-int/lit8 v6, v3, 0x1

    invoke-virtual {v4}, Ljava/util/Vector;->size()I

    move-result v7

    invoke-direct {v5, v6, v0, v7}, Lcom/dchoc/hud/HUDItemSurvivalTip;-><init>(ILcom/dchoc/idead/missions/Mission;I)V

    invoke-virtual {v8, v5}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    add-int/lit8 v0, v3, 0x1

    move v3, v0

    goto :goto_3

    :cond_3
    new-instance v3, Lcom/dchoc/hud/HUDTouchArea;

    iget-object v0, p0, Lcom/dchoc/windows/WindowStuff;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, v9}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v7

    move v4, v2

    move v5, v1

    move v6, v1

    move v9, v1

    invoke-direct/range {v3 .. v9}, Lcom/dchoc/hud/HUDTouchArea;-><init>(ZZZLcom/dchoc/spriteobject/CollisionBox;Ljava/util/Vector;Z)V

    sput-object v3, Lcom/dchoc/windows/WindowStuff;->smSurvivalTipsArea:Lcom/dchoc/hud/HUDTouchArea;

    sget-object v0, Lcom/dchoc/windows/WindowStuff;->smSurvivalTipsArea:Lcom/dchoc/hud/HUDTouchArea;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDTouchArea;->setScrollbar(Z)V

    sget-object v0, Lcom/dchoc/windows/WindowStuff;->smCollectionsArea:Lcom/dchoc/hud/HUDTouchArea;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDTouchArea;->setVisible(Z)V

    sget-object v0, Lcom/dchoc/windows/WindowStuff;->smAchievementsArea:Lcom/dchoc/hud/HUDTouchArea;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDTouchArea;->setVisible(Z)V

    sget-object v0, Lcom/dchoc/windows/WindowStuff;->smSurvivalTipsArea:Lcom/dchoc/hud/HUDTouchArea;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDTouchArea;->setVisible(Z)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowStuff;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v3, Lcom/dchoc/windows/WindowStuff;->smTitle:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v3}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowStuff;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v3, p0, Lcom/dchoc/windows/WindowStuff;->mButtonClose:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v0, v3}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowStuff;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v3, Lcom/dchoc/windows/WindowStuff;->smCurrencyCash:Lcom/dchoc/hud/HUDCounter;

    invoke-virtual {v0, v3}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowStuff;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v3, Lcom/dchoc/windows/WindowStuff;->smCurrencyCoins:Lcom/dchoc/hud/HUDCounter;

    invoke-virtual {v0, v3}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowStuff;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v3, Lcom/dchoc/windows/WindowStuff;->smYellowBackground:Lcom/dchoc/hud/RoundRectangle;

    invoke-virtual {v0, v3}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowStuff;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v3, Lcom/dchoc/windows/WindowStuff;->smPages:[Lcom/dchoc/hud/HUDTab;

    aget-object v3, v3, v2

    invoke-virtual {v0, v3}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowStuff;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v3, Lcom/dchoc/windows/WindowStuff;->smPages:[Lcom/dchoc/hud/HUDTab;

    aget-object v3, v3, v1

    invoke-virtual {v0, v3}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowStuff;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v3, Lcom/dchoc/windows/WindowStuff;->smPages:[Lcom/dchoc/hud/HUDTab;

    aget-object v3, v3, v10

    invoke-virtual {v0, v3}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowStuff;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v3, Lcom/dchoc/windows/WindowStuff;->smPages:[Lcom/dchoc/hud/HUDTab;

    aget-object v3, v3, v11

    invoke-virtual {v0, v3}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowStuff;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v3, Lcom/dchoc/windows/WindowStuff;->smCollectionsArea:Lcom/dchoc/hud/HUDTouchArea;

    invoke-virtual {v0, v3}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowStuff;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v3, Lcom/dchoc/windows/WindowStuff;->smAchievementsArea:Lcom/dchoc/hud/HUDTouchArea;

    invoke-virtual {v0, v3}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowStuff;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v3, Lcom/dchoc/windows/WindowStuff;->smSurvivalTipsArea:Lcom/dchoc/hud/HUDTouchArea;

    invoke-virtual {v0, v3}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowStuff;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v3, Lcom/dchoc/windows/WindowStuff;->smAchievementsLocked:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v3}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    invoke-direct {p0}, Lcom/dchoc/windows/WindowStuff;->createInventoryArea()V

    sget-object v0, Lcom/dchoc/windows/WindowStuff;->smInventoryArea:Lcom/dchoc/hud/HUDTouchArea;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDTouchArea;->setVisible(Z)V

    sget-object v0, Lcom/dchoc/windows/WindowStuff;->smCollectionsArea:Lcom/dchoc/hud/HUDTouchArea;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDTouchArea;->setFadingBorder(Z)V

    sget-object v0, Lcom/dchoc/windows/WindowStuff;->smSurvivalTipsArea:Lcom/dchoc/hud/HUDTouchArea;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDTouchArea;->setFadingBorder(Z)V

    sget-object v0, Lcom/dchoc/windows/WindowStuff;->smAchievementsArea:Lcom/dchoc/hud/HUDTouchArea;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDTouchArea;->setFadingBorder(Z)V

    return-void
.end method

.method private createInventoryArea()V
    .locals 11

    const/4 v10, 0x7

    const/4 v2, 0x1

    const/4 v1, 0x0

    sget-boolean v0, Lcom/dchoc/hud/HUD;->DEBUG:Z

    if-eqz v0, :cond_0

    :cond_0
    iget-object v0, p0, Lcom/dchoc/windows/WindowStuff;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v3, Lcom/dchoc/windows/WindowStuff;->smInventoryArea:Lcom/dchoc/hud/HUDTouchArea;

    invoke-virtual {v0, v3}, Lcom/dchoc/hud/HUDCollection;->removeObject(Lcom/dchoc/hud/HUDObject;)V

    new-instance v5, Ljava/util/Vector;

    const/16 v0, 0x10

    invoke-direct {v5, v0}, Ljava/util/Vector;-><init>(I)V

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getInventory()Lcom/dchoc/idead/player/Inventory;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/player/Inventory;->getItems()Lcom/dchoc/collection/HashTable;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/collection/HashTable;->getNodes()[Lcom/dchoc/collection/HashTableNode;

    move-result-object v7

    iget-object v0, p0, Lcom/dchoc/windows/WindowStuff;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, v10}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v8

    move v4, v1

    :goto_0
    array-length v0, v7

    if-ge v4, v0, :cond_4

    aget-object v0, v7, v4

    move-object v6, v0

    :goto_1
    if-eqz v6, :cond_3

    invoke-virtual {v6}, Lcom/dchoc/collection/HashTableNode;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/player/InventoryItem;

    invoke-virtual {v0}, Lcom/dchoc/idead/player/InventoryItem;->getItem()Lcom/dchoc/idead/items/Item;

    move-result-object v3

    invoke-virtual {v3}, Lcom/dchoc/idead/items/Item;->getType()I

    move-result v3

    const/16 v9, 0x777

    if-eq v3, v9, :cond_2

    const/16 v9, 0x2f

    if-ne v3, v9, :cond_1

    invoke-virtual {v0}, Lcom/dchoc/idead/player/InventoryItem;->getItem()Lcom/dchoc/idead/items/Item;

    move-result-object v3

    check-cast v3, Lcom/dchoc/idead/items/CollectibleItem;

    invoke-static {v3}, Lcom/dchoc/idead/items/ItemManager;->getCollectionByCollectible(Lcom/dchoc/idead/items/CollectibleItem;)Lcom/dchoc/idead/items/Collection;

    move-result-object v3

    if-nez v3, :cond_2

    :cond_1
    const/4 v3, 0x4

    invoke-static {v5, v0, v8, v3}, Lcom/dchoc/hud/HUDSetOfSlots;->addSlotToSet(Ljava/util/Vector;Ljava/lang/Object;II)V

    :cond_2
    invoke-virtual {v6}, Lcom/dchoc/collection/HashTableNode;->getNext()Lcom/dchoc/collection/HashTableNode;

    move-result-object v0

    move-object v6, v0

    goto :goto_1

    :cond_3
    add-int/lit8 v0, v4, 0x1

    move v4, v0

    goto :goto_0

    :cond_4
    new-instance v0, Lcom/dchoc/hud/HUDTouchArea;

    iget-object v3, p0, Lcom/dchoc/windows/WindowStuff;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v3, v10}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v4

    move v3, v2

    move v6, v1

    invoke-direct/range {v0 .. v6}, Lcom/dchoc/hud/HUDTouchArea;-><init>(ZZZLcom/dchoc/spriteobject/CollisionBox;Ljava/util/Vector;Z)V

    sput-object v0, Lcom/dchoc/windows/WindowStuff;->smInventoryArea:Lcom/dchoc/hud/HUDTouchArea;

    sget-object v0, Lcom/dchoc/windows/WindowStuff;->smInventoryArea:Lcom/dchoc/hud/HUDTouchArea;

    invoke-virtual {v0, p0}, Lcom/dchoc/hud/HUDTouchArea;->setParent(Lcom/dchoc/hud/HUDObject;)V

    sget-object v0, Lcom/dchoc/windows/WindowStuff;->smInventoryArea:Lcom/dchoc/hud/HUDTouchArea;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDTouchArea;->setFadingBorder(Z)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowStuff;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowStuff;->smInventoryArea:Lcom/dchoc/hud/HUDTouchArea;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    return-void
.end method


# virtual methods
.method public callback(I)V
    .locals 3

    const/4 v2, 0x1

    const/4 v1, 0x0

    sget-object v0, Lcom/dchoc/windows/WindowStuff;->smAchievementsArea:Lcom/dchoc/hud/HUDTouchArea;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDTouchArea;->setVisible(Z)V

    sget-object v0, Lcom/dchoc/windows/WindowStuff;->smCollectionsArea:Lcom/dchoc/hud/HUDTouchArea;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDTouchArea;->setVisible(Z)V

    sget-object v0, Lcom/dchoc/windows/WindowStuff;->smInventoryArea:Lcom/dchoc/hud/HUDTouchArea;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDTouchArea;->setVisible(Z)V

    sget-object v0, Lcom/dchoc/windows/WindowStuff;->smSurvivalTipsArea:Lcom/dchoc/hud/HUDTouchArea;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDTouchArea;->setVisible(Z)V

    sget-object v0, Lcom/dchoc/windows/WindowStuff;->smAchievementsLocked:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDAutoTextField;->setVisible(Z)V

    sget-object v0, Lcom/dchoc/windows/WindowStuff;->smAchievementsArea:Lcom/dchoc/hud/HUDTouchArea;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDTouchArea;->setHideItems(Z)V

    packed-switch p1, :pswitch_data_0

    :cond_0
    :goto_0
    invoke-virtual {p0}, Lcom/dchoc/windows/WindowStuff;->trackTab()V

    return-void

    :pswitch_0
    sget-object v0, Lcom/dchoc/windows/WindowStuff;->TAB_NAMES:[Ljava/lang/String;

    aget-object v0, v0, v1

    iput-object v0, p0, Lcom/dchoc/windows/WindowStuff;->mActiveAreaName:Ljava/lang/String;

    sget-object v0, Lcom/dchoc/windows/WindowStuff;->smInventoryArea:Lcom/dchoc/hud/HUDTouchArea;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDTouchArea;->setVisible(Z)V

    goto :goto_0

    :pswitch_1
    sget-object v0, Lcom/dchoc/windows/WindowStuff;->TAB_NAMES:[Ljava/lang/String;

    aget-object v0, v0, v2

    iput-object v0, p0, Lcom/dchoc/windows/WindowStuff;->mActiveAreaName:Ljava/lang/String;

    sget-object v0, Lcom/dchoc/windows/WindowStuff;->smCollectionsArea:Lcom/dchoc/hud/HUDTouchArea;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDTouchArea;->setVisible(Z)V

    goto :goto_0

    :pswitch_2
    sget-object v0, Lcom/dchoc/windows/WindowStuff;->TAB_NAMES:[Ljava/lang/String;

    const/4 v1, 0x3

    aget-object v0, v0, v1

    iput-object v0, p0, Lcom/dchoc/windows/WindowStuff;->mActiveAreaName:Ljava/lang/String;

    sget-object v0, Lcom/dchoc/windows/WindowStuff;->smAchievementsArea:Lcom/dchoc/hud/HUDTouchArea;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDTouchArea;->setVisible(Z)V

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v0

    invoke-static {}, Lcom/dchoc/idead/tuner/Tuner;->getLevelToUnlockAchievements()I

    move-result v1

    if-ge v0, v1, :cond_0

    sget-object v0, Lcom/dchoc/windows/WindowStuff;->smAchievementsArea:Lcom/dchoc/hud/HUDTouchArea;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDTouchArea;->setHideItems(Z)V

    sget-object v0, Lcom/dchoc/windows/WindowStuff;->smAchievementsLocked:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDAutoTextField;->setVisible(Z)V

    goto :goto_0

    :pswitch_3
    sget-object v0, Lcom/dchoc/windows/WindowStuff;->TAB_NAMES:[Ljava/lang/String;

    const/4 v1, 0x2

    aget-object v0, v0, v1

    iput-object v0, p0, Lcom/dchoc/windows/WindowStuff;->mActiveAreaName:Ljava/lang/String;

    sget-object v0, Lcom/dchoc/windows/WindowStuff;->smSurvivalTipsArea:Lcom/dchoc/hud/HUDTouchArea;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDTouchArea;->setVisible(Z)V

    goto :goto_0

    nop

    :pswitch_data_0
    .packed-switch 0x3e8
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_3
    .end packed-switch
.end method

.method public getActiveAreaName()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/windows/WindowStuff;->mActiveAreaName:Ljava/lang/String;

    return-object v0
.end method

.method public open()V
    .locals 3

    const/4 v2, 0x0

    invoke-super {p0}, Lcom/dchoc/windows/Window;->open()V

    invoke-direct {p0}, Lcom/dchoc/windows/WindowStuff;->createInventoryArea()V

    move v1, v2

    :goto_0
    sget-object v0, Lcom/dchoc/windows/WindowStuff;->smCollectionsArea:Lcom/dchoc/hud/HUDTouchArea;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDTouchArea;->getItems()Ljava/util/Vector;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_0

    sget-object v0, Lcom/dchoc/windows/WindowStuff;->smCollectionsArea:Lcom/dchoc/hud/HUDTouchArea;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDTouchArea;->getItems()Ljava/util/Vector;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/hud/HUDItemCollection;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDItemCollection;->refresh()V

    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0

    :cond_0
    move v1, v2

    :goto_1
    sget-object v0, Lcom/dchoc/windows/WindowStuff;->smAchievementsArea:Lcom/dchoc/hud/HUDTouchArea;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDTouchArea;->getItems()Ljava/util/Vector;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_1

    sget-object v0, Lcom/dchoc/windows/WindowStuff;->smAchievementsArea:Lcom/dchoc/hud/HUDTouchArea;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDTouchArea;->getItems()Ljava/util/Vector;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/hud/HUDItemAchievement;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDItemAchievement;->refresh()V

    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_1

    :cond_1
    :goto_2
    sget-object v0, Lcom/dchoc/windows/WindowStuff;->smSurvivalTipsArea:Lcom/dchoc/hud/HUDTouchArea;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDTouchArea;->getItems()Ljava/util/Vector;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v2, v0, :cond_2

    sget-object v0, Lcom/dchoc/windows/WindowStuff;->smSurvivalTipsArea:Lcom/dchoc/hud/HUDTouchArea;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDTouchArea;->getItems()Ljava/util/Vector;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/hud/HUDItemSurvivalTip;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDItemSurvivalTip;->refresh()V

    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    :cond_2
    const/16 v0, 0x3e8

    invoke-virtual {p0, v0}, Lcom/dchoc/windows/WindowStuff;->openTab(I)V

    return-void
.end method

.method public openTab(I)V
    .locals 2

    packed-switch p1, :pswitch_data_0

    :goto_0
    return-void

    :pswitch_0
    sget-object v0, Lcom/dchoc/windows/WindowStuff;->smPages:[Lcom/dchoc/hud/HUDTab;

    add-int/lit16 v1, p1, -0x3e8

    aget-object v0, v0, v1

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDTab;->press()V

    invoke-virtual {p0, p1}, Lcom/dchoc/windows/WindowStuff;->callback(I)V

    goto :goto_0

    nop

    :pswitch_data_0
    .packed-switch 0x3e8
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method public scrollToCollection(Lcom/dchoc/idead/items/Collection;)V
    .locals 3

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    sget-object v0, Lcom/dchoc/windows/WindowStuff;->smCollectionsArea:Lcom/dchoc/hud/HUDTouchArea;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDTouchArea;->getItems()Ljava/util/Vector;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_0

    sget-object v0, Lcom/dchoc/windows/WindowStuff;->smCollectionsArea:Lcom/dchoc/hud/HUDTouchArea;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDTouchArea;->getItems()Ljava/util/Vector;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/hud/HUDItemCollection;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDItemCollection;->getCollection()Lcom/dchoc/idead/items/Collection;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/items/Collection;->getID()I

    move-result v0

    invoke-virtual {p1}, Lcom/dchoc/idead/items/Collection;->getID()I

    move-result v2

    if-ne v0, v2, :cond_1

    sget-object v0, Lcom/dchoc/windows/WindowStuff;->smCollectionsArea:Lcom/dchoc/hud/HUDTouchArea;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDTouchArea;->gotoPage(I)V

    :cond_0
    return-void

    :cond_1
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0
.end method
