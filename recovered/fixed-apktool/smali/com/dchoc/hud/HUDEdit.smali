.class public Lcom/dchoc/hud/HUDEdit;
.super Lcom/dchoc/hud/HUDCollection;


# static fields
.field public static final BUTTON_ACCEPT:I = 0x4

.field public static final BUTTON_CANCEL:I = 0x3

.field public static final BUTTON_ROTATE:I = 0x0

.field public static final BUTTON_SELL:I = 0x2

.field public static final BUTTON_STORE:I = 0x1

.field public static final COLLISION_CANCEL:I = 0x3

.field public static final COLLISION_ROTATE:I = 0x0

.field public static final COLLISION_SELL:I = 0x2

.field public static final COLLISION_STORE:I = 0x1

.field public static final COLLISION_STRIPE_TEXT:I

.field private static smParams:[Ljava/lang/String;


# instance fields
.field private mButtonAccept:Lcom/dchoc/hud/HUDButton;

.field private mButtonCancel:Lcom/dchoc/hud/HUDButton;

.field private mButtonRotate:Lcom/dchoc/hud/HUDButton;

.field private mButtonSell:Lcom/dchoc/hud/HUDButton;

.field private mButtonStore:Lcom/dchoc/hud/HUDButton;

.field private mHireNeighbor:Lcom/dchoc/idead/servlets/HireNeighbor;

.field private mHireSelectionText:Ljava/lang/String;

.field private mImageBackground:Lcom/dchoc/hud/HUDImage;

.field private mImageStripe:Lcom/dchoc/hud/HUDImage;

.field private mLayout:Lcom/dchoc/spriteobject/SpriteObject;

.field private mObjectRotation:I

.field private mObjectTile:Lcom/dchoc/idead/isometric/IsometricTile;

.field private mState:I

.field private mTextStripe:Lcom/dchoc/hud/HUDAutoTextField;

.field private mTrackingEvent:Lcom/dchoc/idead/tracking/HireEvent;


# direct methods
.method protected constructor <init>()V
    .locals 13

    const/4 v12, 0x3

    const/4 v11, 0x2

    const/4 v10, 0x1

    const/4 v1, 0x0

    invoke-direct {p0}, Lcom/dchoc/hud/HUDCollection;-><init>()V

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v8

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    move-result v9

    const v0, 0x138d2

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->load(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/hud/HUDEdit;->mLayout:Lcom/dchoc/spriteobject/SpriteObject;

    new-instance v0, Lcom/dchoc/hud/HUDImage;

    iget-object v2, p0, Lcom/dchoc/hud/HUDEdit;->mLayout:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-direct {v0, v2, v8, v9, v1}, Lcom/dchoc/hud/HUDImage;-><init>(Lcom/dchoc/spriteobject/SpriteObject;IIZ)V

    iput-object v0, p0, Lcom/dchoc/hud/HUDEdit;->mImageBackground:Lcom/dchoc/hud/HUDImage;

    iget-object v0, p0, Lcom/dchoc/hud/HUDEdit;->mImageBackground:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {p0, v0}, Lcom/dchoc/hud/HUDEdit;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDEdit;->mLayout:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v3

    new-instance v0, Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v2

    add-int/2addr v2, v8

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v3

    add-int/2addr v3, v9

    const v4, 0x1243e

    const/16 v5, 0xf

    invoke-direct/range {v0 .. v5}, Lcom/dchoc/hud/HUDButton;-><init>(IIIIB)V

    iput-object v0, p0, Lcom/dchoc/hud/HUDEdit;->mButtonRotate:Lcom/dchoc/hud/HUDButton;

    iget-object v0, p0, Lcom/dchoc/hud/HUDEdit;->mButtonRotate:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {p0, v0}, Lcom/dchoc/hud/HUDEdit;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDEdit;->mLayout:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, v10}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    new-instance v2, Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v3

    add-int v4, v8, v3

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v0

    add-int v5, v9, v0

    const v6, 0x138de

    const/16 v7, 0x11

    move v3, v10

    invoke-direct/range {v2 .. v7}, Lcom/dchoc/hud/HUDButton;-><init>(IIIIB)V

    iput-object v2, p0, Lcom/dchoc/hud/HUDEdit;->mButtonStore:Lcom/dchoc/hud/HUDButton;

    iget-object v0, p0, Lcom/dchoc/hud/HUDEdit;->mButtonStore:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {p0, v0}, Lcom/dchoc/hud/HUDEdit;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDEdit;->mLayout:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, v11}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    new-instance v2, Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v3

    add-int v4, v8, v3

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v0

    add-int v5, v9, v0

    const v6, 0x12446

    const/16 v7, 0x10

    move v3, v11

    invoke-direct/range {v2 .. v7}, Lcom/dchoc/hud/HUDButton;-><init>(IIIIB)V

    iput-object v2, p0, Lcom/dchoc/hud/HUDEdit;->mButtonSell:Lcom/dchoc/hud/HUDButton;

    iget-object v0, p0, Lcom/dchoc/hud/HUDEdit;->mButtonSell:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {p0, v0}, Lcom/dchoc/hud/HUDEdit;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDEdit;->mLayout:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, v12}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    new-instance v2, Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v3

    add-int v4, v8, v3

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v0

    add-int v5, v9, v0

    const v6, 0x13c05

    const/16 v7, 0xc

    move v3, v12

    invoke-direct/range {v2 .. v7}, Lcom/dchoc/hud/HUDButton;-><init>(IIIIB)V

    iput-object v2, p0, Lcom/dchoc/hud/HUDEdit;->mButtonCancel:Lcom/dchoc/hud/HUDButton;

    iget-object v0, p0, Lcom/dchoc/hud/HUDEdit;->mButtonCancel:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {p0, v0}, Lcom/dchoc/hud/HUDEdit;->addObject(Lcom/dchoc/hud/HUDObject;)V

    const v0, 0x138ce

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    new-instance v2, Lcom/dchoc/hud/HUDImage;

    invoke-direct {v2, v0, v8, v9, v1}, Lcom/dchoc/hud/HUDImage;-><init>(Lcom/dchoc/spriteobject/SpriteObject;IIZ)V

    iput-object v2, p0, Lcom/dchoc/hud/HUDEdit;->mImageStripe:Lcom/dchoc/hud/HUDImage;

    iget-object v2, p0, Lcom/dchoc/hud/HUDEdit;->mImageStripe:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {p0, v2}, Lcom/dchoc/hud/HUDEdit;->addObject(Lcom/dchoc/hud/HUDObject;)V

    invoke-virtual {v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    new-instance v2, Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v3

    add-int/2addr v3, v8

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v4

    add-int/2addr v4, v9

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v5

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v0

    invoke-direct {v2, v3, v4, v5, v0}, Lcom/dchoc/hud/HUDAutoTextField;-><init>(IIII)V

    iput-object v2, p0, Lcom/dchoc/hud/HUDEdit;->mTextStripe:Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v0, p0, Lcom/dchoc/hud/HUDEdit;->mTextStripe:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v1, v10}, Lcom/dchoc/hud/HUDAutoTextField;->setCentered(ZZ)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDEdit;->mTextStripe:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v10}, Lcom/dchoc/hud/HUDAutoTextField;->setSplitUsingWidth(Z)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDEdit;->mTextStripe:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {p0, v0}, Lcom/dchoc/hud/HUDEdit;->addObject(Lcom/dchoc/hud/HUDObject;)V

    new-instance v2, Lcom/dchoc/hud/HUDButton;

    const/4 v3, 0x4

    const v6, 0x12b70

    const/16 v7, 0xe

    move v4, v1

    move v5, v1

    invoke-direct/range {v2 .. v7}, Lcom/dchoc/hud/HUDButton;-><init>(IIIIB)V

    iput-object v2, p0, Lcom/dchoc/hud/HUDEdit;->mButtonAccept:Lcom/dchoc/hud/HUDButton;

    iget-object v0, p0, Lcom/dchoc/hud/HUDEdit;->mButtonAccept:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDButton;->setVisible(Z)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDEdit;->mButtonAccept:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDButton;->setForcedPosition(I)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDEdit;->mButtonAccept:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {p0, v0}, Lcom/dchoc/hud/HUDEdit;->addObject(Lcom/dchoc/hud/HUDObject;)V

    new-instance v0, Lcom/dchoc/idead/servlets/HireNeighbor;

    invoke-direct {v0}, Lcom/dchoc/idead/servlets/HireNeighbor;-><init>()V

    iput-object v0, p0, Lcom/dchoc/hud/HUDEdit;->mHireNeighbor:Lcom/dchoc/idead/servlets/HireNeighbor;

    new-instance v0, Lcom/dchoc/idead/tracking/HireEvent;

    invoke-direct {v0}, Lcom/dchoc/idead/tracking/HireEvent;-><init>()V

    iput-object v0, p0, Lcom/dchoc/hud/HUDEdit;->mTrackingEvent:Lcom/dchoc/idead/tracking/HireEvent;

    new-array v0, v11, [Ljava/lang/String;

    sput-object v0, Lcom/dchoc/hud/HUDEdit;->smParams:[Ljava/lang/String;

    return-void
.end method

.method private enableButtons(ZZZ)V
    .locals 1

    iget-object v0, p0, Lcom/dchoc/hud/HUDEdit;->mButtonRotate:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v0, p1}, Lcom/dchoc/hud/HUDButton;->setEnabled(Z)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDEdit;->mButtonStore:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v0, p2}, Lcom/dchoc/hud/HUDButton;->setEnabled(Z)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDEdit;->mButtonSell:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v0, p3}, Lcom/dchoc/hud/HUDButton;->setEnabled(Z)V

    return-void
.end method

.method private restoreObjectPosition(Lcom/dchoc/idead/isometric/IsometricObject;)V
    .locals 2

    if-nez p1, :cond_0

    :goto_0
    return-void

    :cond_0
    iget-object v0, p0, Lcom/dchoc/hud/HUDEdit;->mObjectTile:Lcom/dchoc/idead/isometric/IsometricTile;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/dchoc/hud/HUDEdit;->mObjectTile:Lcom/dchoc/idead/isometric/IsometricTile;

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricTile;->getX()F

    move-result v0

    iget-object v1, p0, Lcom/dchoc/hud/HUDEdit;->mObjectTile:Lcom/dchoc/idead/isometric/IsometricTile;

    invoke-virtual {v1}, Lcom/dchoc/idead/isometric/IsometricTile;->getY()F

    move-result v1

    invoke-virtual {p1, v0, v1}, Lcom/dchoc/idead/isometric/IsometricObject;->setPosition(FF)V

    :cond_1
    invoke-static {}, Lcom/dchoc/idead/isometric/IsometricUtils;->getScene()Lcom/dchoc/idead/isometric/IsometricScene;

    move-result-object v0

    iget v1, p0, Lcom/dchoc/hud/HUDEdit;->mObjectRotation:I

    invoke-virtual {v0, p1, v1}, Lcom/dchoc/idead/isometric/IsometricScene;->setObjectRotation(Lcom/dchoc/idead/isometric/IsometricObject;I)V

    goto :goto_0
.end method

.method private storeObjectPosition(Lcom/dchoc/idead/isometric/IsometricObject;)V
    .locals 1

    if-nez p1, :cond_0

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/dchoc/hud/HUDEdit;->mObjectTile:Lcom/dchoc/idead/isometric/IsometricTile;

    const/4 v0, 0x1

    iput v0, p0, Lcom/dchoc/hud/HUDEdit;->mObjectRotation:I

    :goto_0
    return-void

    :cond_0
    invoke-virtual {p1}, Lcom/dchoc/idead/isometric/IsometricObject;->getTile()Lcom/dchoc/idead/isometric/IsometricTile;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/hud/HUDEdit;->mObjectTile:Lcom/dchoc/idead/isometric/IsometricTile;

    invoke-static {}, Lcom/dchoc/idead/isometric/IsometricUtils;->getScene()Lcom/dchoc/idead/isometric/IsometricScene;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/dchoc/idead/isometric/IsometricScene;->getObjectRotation(Lcom/dchoc/idead/isometric/IsometricObject;)I

    move-result v0

    iput v0, p0, Lcom/dchoc/hud/HUDEdit;->mObjectRotation:I

    goto :goto_0
.end method


# virtual methods
.method public callback(I)V
    .locals 10

    const/16 v9, 0x16

    const/4 v6, 0x6

    const/4 v5, 0x0

    const/4 v2, 0x5

    const/4 v1, 0x1

    invoke-static {}, Lcom/dchoc/idead/isometric/IsometricUtils;->getScene()Lcom/dchoc/idead/isometric/IsometricScene;

    move-result-object v8

    invoke-virtual {v8}, Lcom/dchoc/idead/isometric/IsometricScene;->getSelectedObject()Lcom/dchoc/idead/isometric/IsometricObject;

    move-result-object v7

    packed-switch p1, :pswitch_data_0

    :cond_0
    :goto_0
    return-void

    :pswitch_0
    if-eqz v7, :cond_0

    invoke-virtual {v8, v7}, Lcom/dchoc/idead/isometric/IsometricScene;->rotateObject(Lcom/dchoc/idead/isometric/IsometricObject;)V

    invoke-virtual {v8}, Lcom/dchoc/idead/isometric/IsometricScene;->checkSelectedObjectAtValidPosition()V

    goto :goto_0

    :pswitch_1
    if-eqz v7, :cond_0

    invoke-virtual {v8, v7, v1}, Lcom/dchoc/idead/isometric/IsometricScene;->removeObject(Lcom/dchoc/idead/isometric/IsometricObject;Z)V

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getInventory()Lcom/dchoc/idead/player/Inventory;

    move-result-object v0

    invoke-virtual {v7}, Lcom/dchoc/idead/isometric/IsometricObject;->getItem()Lcom/dchoc/idead/items/Item;

    move-result-object v3

    invoke-virtual {v0, v3, v1}, Lcom/dchoc/idead/player/Inventory;->addItem(Lcom/dchoc/idead/items/Item;I)Lcom/dchoc/idead/player/InventoryItem;

    invoke-static {v2}, Lcom/dchoc/hud/HUD;->changeState(I)V

    goto :goto_0

    :pswitch_2
    if-eqz v7, :cond_0

    const/16 v0, 0xf

    invoke-static {v0}, Lcom/dchoc/hud/WindowManager;->getWindow(I)Lcom/dchoc/windows/Window;

    move-result-object v0

    check-cast v0, Lcom/dchoc/windows/WindowSellItem;

    invoke-virtual {v0, v7}, Lcom/dchoc/windows/WindowSellItem;->setObject(Lcom/dchoc/idead/isometric/IsometricObject;)V

    const/16 v0, 0xf

    invoke-static {v0}, Lcom/dchoc/hud/WindowManager;->openWindow(I)V

    goto :goto_0

    :pswitch_3
    invoke-virtual {p0}, Lcom/dchoc/hud/HUDEdit;->cancelCurrentState()V

    iget v0, p0, Lcom/dchoc/hud/HUDEdit;->mState:I

    const/4 v3, 0x2

    if-ne v0, v3, :cond_1

    const/16 v0, 0x14

    invoke-static {v0}, Lcom/dchoc/hud/WindowManager;->openWindow(I)V

    invoke-static {v1}, Lcom/dchoc/hud/HUD;->changeState(I)V

    goto :goto_0

    :cond_1
    iget v0, p0, Lcom/dchoc/hud/HUDEdit;->mState:I

    const/4 v3, 0x4

    if-ne v0, v3, :cond_2

    invoke-static {v9}, Lcom/dchoc/hud/WindowManager;->openWindow(I)V

    invoke-static {v9}, Lcom/dchoc/hud/WindowManager;->getWindow(I)Lcom/dchoc/windows/Window;

    move-result-object v0

    check-cast v0, Lcom/dchoc/windows/WindowMarket;

    invoke-virtual {v0}, Lcom/dchoc/windows/WindowMarket;->setPreviouMode()V

    invoke-static {v1}, Lcom/dchoc/hud/HUD;->changeState(I)V

    goto :goto_0

    :cond_2
    iget v0, p0, Lcom/dchoc/hud/HUDEdit;->mState:I

    if-eq v0, v6, :cond_3

    iget v0, p0, Lcom/dchoc/hud/HUDEdit;->mState:I

    const/4 v3, 0x3

    if-eq v0, v3, :cond_3

    iget v0, p0, Lcom/dchoc/hud/HUDEdit;->mState:I

    if-ne v0, v2, :cond_4

    :cond_3
    invoke-static {v1}, Lcom/dchoc/hud/HUD;->changeState(I)V

    goto :goto_0

    :cond_4
    invoke-static {v2}, Lcom/dchoc/hud/HUD;->changeState(I)V

    goto :goto_0

    :pswitch_4
    if-eqz v7, :cond_0

    iget v0, p0, Lcom/dchoc/hud/HUDEdit;->mState:I

    if-ne v0, v6, :cond_7

    invoke-static {}, Lcom/dchoc/idead/GameEngine;->getInstance()Lcom/dchoc/idead/GameEngine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/GameEngine;->getNeighbor()Lcom/dchoc/idead/player/NeighborProfile;

    move-result-object v0

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getCoins()I

    move-result v2

    const/16 v3, 0xc8

    if-ge v2, v3, :cond_5

    const/16 v0, 0xb

    invoke-static {v0}, Lcom/dchoc/hud/WindowManager;->getWindow(I)Lcom/dchoc/windows/Window;

    move-result-object v0

    check-cast v0, Lcom/dchoc/windows/WindowOutOfCashCoins;

    invoke-virtual {v0, v1}, Lcom/dchoc/windows/WindowOutOfCashCoins;->setMode(I)V

    const/16 v0, 0xb

    invoke-static {v0}, Lcom/dchoc/hud/WindowManager;->openWindow(I)V

    goto/16 :goto_0

    :cond_5
    iget-object v1, p0, Lcom/dchoc/hud/HUDEdit;->mHireNeighbor:Lcom/dchoc/idead/servlets/HireNeighbor;

    invoke-virtual {v1, v0, v7}, Lcom/dchoc/idead/servlets/HireNeighbor;->init(Lcom/dchoc/idead/player/NeighborProfile;Lcom/dchoc/idead/isometric/IsometricObject;)V

    iget-object v1, p0, Lcom/dchoc/hud/HUDEdit;->mHireNeighbor:Lcom/dchoc/idead/servlets/HireNeighbor;

    invoke-virtual {v1}, Lcom/dchoc/idead/servlets/HireNeighbor;->execute()V

    iget-object v1, p0, Lcom/dchoc/hud/HUDEdit;->mTrackingEvent:Lcom/dchoc/idead/tracking/HireEvent;

    invoke-virtual {v0}, Lcom/dchoc/idead/player/NeighborProfile;->getUserID()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v7}, Lcom/dchoc/idead/isometric/IsometricObject;->getItem()Lcom/dchoc/idead/items/Item;

    move-result-object v3

    invoke-virtual {v3}, Lcom/dchoc/idead/items/Item;->getType()I

    move-result v3

    invoke-virtual {v7}, Lcom/dchoc/idead/isometric/IsometricObject;->getItem()Lcom/dchoc/idead/items/Item;

    move-result-object v4

    invoke-virtual {v4}, Lcom/dchoc/idead/items/Item;->getSubType()I

    move-result v4

    invoke-virtual {v1, v2, v3, v4}, Lcom/dchoc/idead/tracking/HireEvent;->trackHire(Ljava/lang/String;II)V

    invoke-virtual {v0}, Lcom/dchoc/idead/player/NeighborProfile;->isWifiFriend()Z

    move-result v1

    if-eqz v1, :cond_6

    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->clear()V

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Neighbor Id - "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Lcom/dchoc/idead/player/NeighborProfile;->getUserID()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " : Action - "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget-object v3, Lcom/dchoc/toolkit/CsvIDs;->CSV_ID_NAMES:[Ljava/lang/String;

    invoke-virtual {v7}, Lcom/dchoc/idead/isometric/IsometricObject;->getItem()Lcom/dchoc/idead/items/Item;

    move-result-object v4

    invoke-virtual {v4}, Lcom/dchoc/idead/items/Item;->getType()I

    move-result v4

    aget-object v3, v3, v4

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Level - "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v2, "Hire Neighbor AllJoyn"

    invoke-static {v2, v1}, Lcom/flurry/android/FlurryAgent;->logEvent(Ljava/lang/String;Ljava/util/Map;)V

    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventParameter;->PRODUCT:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v3, "Hire Neighbor AllJoyn"

    invoke-virtual {v1, v2, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventParameter;->USER_ACTION:Lcom/dchoc/amagicbox/Constants$EventParameter;

    sget-object v3, Lcom/dchoc/amagicbox/Constants$UserAction;->SENT:Lcom/dchoc/amagicbox/Constants$UserAction;

    invoke-virtual {v3}, Lcom/dchoc/amagicbox/Constants$UserAction;->getId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventParameter;->VALUE:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v3, "1"

    invoke-virtual {v1, v2, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventParameter;->REF_P_ID:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v3, "3"

    invoke-virtual {v1, v2, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventParameter;->REF_P_UID:Lcom/dchoc/amagicbox/Constants$EventParameter;

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v3

    invoke-static {v3}, Lcom/dchoc/amagicbox/AMBHelper;->getPUid(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventParameter;->REF_APP_ID:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v3, "90"

    invoke-virtual {v1, v2, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventParameter;->REF_APP_UID:Lcom/dchoc/amagicbox/Constants$EventParameter;

    invoke-virtual {v0}, Lcom/dchoc/idead/player/NeighborProfile;->getUserID()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v2, v0}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/dchoc/amagicbox/Constants$EventParameter;->RECIPIENT_P_IDS:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v2, "3"

    invoke-virtual {v1, v0, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/dchoc/amagicbox/Constants$EventParameter;->RECIPIENT_P_UIDS:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v2, "Recipient PUid"

    invoke-virtual {v1, v0, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/dchoc/amagicbox/Constants$EventParameter;->PARAM_1:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Level:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/dchoc/DCiDead;->aMBInstance:Lcom/dchoc/amagicbox/AMagicBox;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventGroup;->SOCIAL:Lcom/dchoc/amagicbox/Constants$EventGroup;

    invoke-virtual {v2}, Lcom/dchoc/amagicbox/Constants$EventGroup;->getId()Ljava/lang/String;

    move-result-object v2

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventType;->REQUEST:Lcom/dchoc/amagicbox/Constants$EventType;

    invoke-virtual {v3}, Lcom/dchoc/amagicbox/Constants$EventType;->getId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, v3, v1}, Lcom/dchoc/amagicbox/AMagicBox;->trackEvent(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Z

    goto/16 :goto_0

    :cond_6
    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->clear()V

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Neighbor Id - "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Lcom/dchoc/idead/player/NeighborProfile;->getUserID()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " : Action - "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget-object v3, Lcom/dchoc/toolkit/CsvIDs;->CSV_ID_NAMES:[Ljava/lang/String;

    invoke-virtual {v7}, Lcom/dchoc/idead/isometric/IsometricObject;->getItem()Lcom/dchoc/idead/items/Item;

    move-result-object v4

    invoke-virtual {v4}, Lcom/dchoc/idead/items/Item;->getType()I

    move-result v4

    aget-object v3, v3, v4

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Level - "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v2, "Hire Neighbor"

    invoke-static {v2, v1}, Lcom/flurry/android/FlurryAgent;->logEvent(Ljava/lang/String;Ljava/util/Map;)V

    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventParameter;->PRODUCT:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v3, "Hire Neighbor"

    invoke-virtual {v1, v2, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventParameter;->USER_ACTION:Lcom/dchoc/amagicbox/Constants$EventParameter;

    sget-object v3, Lcom/dchoc/amagicbox/Constants$UserAction;->SENT:Lcom/dchoc/amagicbox/Constants$UserAction;

    invoke-virtual {v3}, Lcom/dchoc/amagicbox/Constants$UserAction;->getId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventParameter;->VALUE:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v3, "1"

    invoke-virtual {v1, v2, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventParameter;->REF_P_ID:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v3, "3"

    invoke-virtual {v1, v2, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventParameter;->REF_P_UID:Lcom/dchoc/amagicbox/Constants$EventParameter;

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v3

    invoke-static {v3}, Lcom/dchoc/amagicbox/AMBHelper;->getPUid(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventParameter;->REF_APP_ID:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v3, "90"

    invoke-virtual {v1, v2, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventParameter;->REF_APP_UID:Lcom/dchoc/amagicbox/Constants$EventParameter;

    invoke-virtual {v0}, Lcom/dchoc/idead/player/NeighborProfile;->getUserID()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v2, v0}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/dchoc/amagicbox/Constants$EventParameter;->RECIPIENT_P_IDS:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v2, "3"

    invoke-virtual {v1, v0, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/dchoc/amagicbox/Constants$EventParameter;->RECIPIENT_P_UIDS:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v2, "Recipient PUid"

    invoke-virtual {v1, v0, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/dchoc/amagicbox/Constants$EventParameter;->PARAM_1:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Level:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/dchoc/DCiDead;->aMBInstance:Lcom/dchoc/amagicbox/AMagicBox;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventGroup;->SOCIAL:Lcom/dchoc/amagicbox/Constants$EventGroup;

    invoke-virtual {v2}, Lcom/dchoc/amagicbox/Constants$EventGroup;->getId()Ljava/lang/String;

    move-result-object v2

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventType;->REQUEST:Lcom/dchoc/amagicbox/Constants$EventType;

    invoke-virtual {v3}, Lcom/dchoc/amagicbox/Constants$EventType;->getId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, v3, v1}, Lcom/dchoc/amagicbox/AMagicBox;->trackEvent(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Z

    goto/16 :goto_0

    :cond_7
    iget v0, p0, Lcom/dchoc/hud/HUDEdit;->mState:I

    const/4 v3, 0x2

    if-ne v0, v3, :cond_9

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getInventory()Lcom/dchoc/idead/player/Inventory;

    move-result-object v0

    invoke-virtual {v7}, Lcom/dchoc/idead/isometric/IsometricObject;->getItem()Lcom/dchoc/idead/items/Item;

    move-result-object v2

    invoke-virtual {v0, v2, v1}, Lcom/dchoc/idead/player/Inventory;->removeItem(Lcom/dchoc/idead/items/Item;I)V

    invoke-virtual {v7}, Lcom/dchoc/idead/isometric/IsometricObject;->getType()I

    move-result v0

    if-ne v0, v6, :cond_8

    move-object v0, v7

    check-cast v0, Lcom/dchoc/idead/objects/FarmingObject;

    invoke-virtual {v0}, Lcom/dchoc/idead/objects/FarmingObject;->resetTimestamp()V

    :cond_8
    invoke-static {v1}, Lcom/dchoc/hud/HUD;->changeState(I)V

    goto/16 :goto_0

    :cond_9
    iget v0, p0, Lcom/dchoc/hud/HUDEdit;->mState:I

    const/4 v3, 0x4

    if-ne v0, v3, :cond_d

    invoke-virtual {v7}, Lcom/dchoc/idead/isometric/IsometricObject;->getItem()Lcom/dchoc/idead/items/Item;

    move-result-object v0

    invoke-static {v0, v1}, Lcom/dchoc/idead/player/PlayerProfile;->buyItem(Lcom/dchoc/idead/items/Item;I)Lcom/dchoc/idead/player/InventoryItem;

    move-result-object v4

    if-eqz v4, :cond_0

    invoke-virtual {v7, v5}, Lcom/dchoc/idead/isometric/IsometricObject;->setHighlighted(Z)V

    invoke-virtual {v7}, Lcom/dchoc/idead/isometric/IsometricObject;->getType()I

    move-result v0

    if-ne v0, v6, :cond_a

    move-object v0, v7

    check-cast v0, Lcom/dchoc/idead/objects/FarmingObject;

    invoke-virtual {v0}, Lcom/dchoc/idead/objects/FarmingObject;->getItem()Lcom/dchoc/idead/items/Item;

    move-result-object v3

    check-cast v3, Lcom/dchoc/idead/items/FarmingItem;

    invoke-virtual {v0}, Lcom/dchoc/idead/objects/FarmingObject;->resetTimestamp()V

    const/16 v0, 0x80

    invoke-virtual {v3}, Lcom/dchoc/idead/items/FarmingItem;->getID()I

    move-result v6

    invoke-static {v0, v6, v1}, Lcom/dchoc/idead/missions/MissionManager;->updateCounter(III)V

    const/16 v0, 0x80

    invoke-virtual {v3}, Lcom/dchoc/idead/items/FarmingItem;->getSubType()I

    move-result v3

    invoke-static {v0, v3, v1}, Lcom/dchoc/idead/missions/MissionManager;->updateCounter(III)V

    const/16 v0, 0x80

    const/16 v3, 0x50

    invoke-static {v0, v3, v1}, Lcom/dchoc/idead/missions/MissionManager;->updateCounter(III)V

    :cond_a
    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getInventory()Lcom/dchoc/idead/player/Inventory;

    move-result-object v0

    invoke-virtual {v0, v4, v1}, Lcom/dchoc/idead/player/Inventory;->removeItem(Lcom/dchoc/idead/player/InventoryItem;I)V

    invoke-virtual {v7}, Lcom/dchoc/idead/isometric/IsometricObject;->getType()I

    move-result v0

    if-eqz v0, :cond_c

    invoke-virtual {v7}, Lcom/dchoc/idead/isometric/IsometricObject;->getItem()Lcom/dchoc/idead/items/Item;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/items/Item;->getLayer()I

    move-result v0

    if-ne v0, v1, :cond_f

    move v6, v5

    :goto_1
    invoke-virtual {v7}, Lcom/dchoc/idead/isometric/IsometricObject;->getX()F

    move-result v0

    invoke-virtual {v7}, Lcom/dchoc/idead/isometric/IsometricObject;->getY()F

    move-result v3

    invoke-virtual {v8, v0, v3}, Lcom/dchoc/idead/isometric/IsometricScene;->getTileAt(FF)Lcom/dchoc/idead/isometric/IsometricTile;

    move-result-object v0

    invoke-virtual {v7}, Lcom/dchoc/idead/isometric/IsometricObject;->getTileSizeX()I

    move-result v3

    invoke-virtual {v7}, Lcom/dchoc/idead/isometric/IsometricObject;->getTileSizeY()I

    move-result v4

    invoke-static/range {v0 .. v6}, Lcom/dchoc/idead/isometric/IsometricUtils;->getTileAsSpiralSearch(Lcom/dchoc/idead/isometric/IsometricTile;IIIIZZ)Lcom/dchoc/idead/isometric/IsometricTile;

    move-result-object v0

    if-nez v0, :cond_b

    invoke-virtual {v8}, Lcom/dchoc/idead/isometric/IsometricScene;->getTileAtCenterOfScreen()Lcom/dchoc/idead/isometric/IsometricTile;

    move-result-object v0

    :cond_b
    invoke-virtual {v7}, Lcom/dchoc/idead/isometric/IsometricObject;->getItem()Lcom/dchoc/idead/items/Item;

    move-result-object v1

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricTile;->getX()F

    move-result v2

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricTile;->getY()F

    move-result v0

    invoke-virtual {v8, v1, v2, v0}, Lcom/dchoc/idead/isometric/IsometricScene;->createObject(Lcom/dchoc/idead/items/Item;FF)Lcom/dchoc/idead/isometric/IsometricObject;

    move-result-object v0

    invoke-virtual {v8, v0}, Lcom/dchoc/idead/isometric/IsometricScene;->setSelectedObject(Lcom/dchoc/idead/isometric/IsometricObject;)V

    invoke-virtual {v8}, Lcom/dchoc/idead/isometric/IsometricScene;->checkSelectedObjectAtValidPosition()V

    iget-object v1, p0, Lcom/dchoc/hud/HUDEdit;->mButtonAccept:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v1, v0}, Lcom/dchoc/hud/HUDButton;->setTargetObject(Lcom/dchoc/idead/isometric/IsometricObject;)V

    goto/16 :goto_0

    :cond_c
    invoke-static {v9}, Lcom/dchoc/hud/WindowManager;->openWindow(I)V

    invoke-static {v9}, Lcom/dchoc/hud/WindowManager;->getWindow(I)Lcom/dchoc/windows/Window;

    move-result-object v0

    check-cast v0, Lcom/dchoc/windows/WindowMarket;

    invoke-virtual {v0}, Lcom/dchoc/windows/WindowMarket;->setPreviouMode()V

    invoke-static {v1}, Lcom/dchoc/hud/HUD;->changeState(I)V

    goto/16 :goto_0

    :cond_d
    iget v0, p0, Lcom/dchoc/hud/HUDEdit;->mState:I

    const/4 v3, 0x3

    if-ne v0, v3, :cond_0

    if-eqz v7, :cond_e

    invoke-virtual {v7}, Lcom/dchoc/idead/isometric/IsometricObject;->getItem()Lcom/dchoc/idead/items/Item;

    move-result-object v0

    const/16 v3, 0x9c4

    invoke-virtual {v0}, Lcom/dchoc/idead/items/Item;->getID()I

    move-result v4

    invoke-static {v3, v4, v1}, Lcom/dchoc/idead/missions/MissionManager;->updateCounter(III)V

    const/16 v3, 0x9c4

    invoke-virtual {v0}, Lcom/dchoc/idead/items/Item;->getType()I

    move-result v4

    invoke-static {v3, v4, v1}, Lcom/dchoc/idead/missions/MissionManager;->updateCounter(III)V

    const/16 v3, 0x9c4

    invoke-virtual {v0}, Lcom/dchoc/idead/items/Item;->getSubType()I

    move-result v0

    invoke-static {v3, v0, v1}, Lcom/dchoc/idead/missions/MissionManager;->updateCounter(III)V

    const/16 v0, 0x9c4

    const/16 v3, 0x50

    invoke-static {v0, v3, v1}, Lcom/dchoc/idead/missions/MissionManager;->updateCounter(III)V

    invoke-virtual {v7}, Lcom/dchoc/idead/isometric/IsometricObject;->getType()I

    move-result v0

    if-ne v0, v2, :cond_e

    invoke-virtual {v8}, Lcom/dchoc/idead/isometric/IsometricScene;->getPlayer()Lcom/dchoc/idead/characters/PlayerCharacter;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/characters/PlayerCharacter;->getCurrentAction()Lcom/dchoc/idead/actions/Action;

    move-result-object v3

    if-eqz v3, :cond_e

    invoke-virtual {v3}, Lcom/dchoc/idead/actions/Action;->getTarget()Lcom/dchoc/idead/isometric/IsometricObject;

    move-result-object v3

    if-ne v3, v7, :cond_e

    invoke-virtual {v0, v1}, Lcom/dchoc/idead/characters/PlayerCharacter;->cancelCurrentAction(Z)V

    invoke-virtual {v7, v5}, Lcom/dchoc/idead/isometric/IsometricObject;->fix(Z)V

    :cond_e
    invoke-virtual {v8}, Lcom/dchoc/idead/isometric/IsometricScene;->setUpdateHiddenObjects()V

    invoke-static {v2}, Lcom/dchoc/hud/HUD;->changeState(I)V

    goto/16 :goto_0

    :cond_f
    move v6, v1

    goto/16 :goto_1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_3
        :pswitch_4
    .end packed-switch
.end method

.method public cancelCurrentState()V
    .locals 5

    const/4 v4, 0x1

    invoke-static {}, Lcom/dchoc/idead/isometric/IsometricUtils;->getScene()Lcom/dchoc/idead/isometric/IsometricScene;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricScene;->getPlayer()Lcom/dchoc/idead/characters/PlayerCharacter;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-virtual {v1, v4}, Lcom/dchoc/idead/characters/PlayerCharacter;->cancelActions(Z)V

    :cond_0
    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricScene;->getSelectedObject()Lcom/dchoc/idead/isometric/IsometricObject;

    move-result-object v1

    if-eqz v1, :cond_1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lcom/dchoc/idead/isometric/IsometricObject;->setHighlighted(Z)V

    :cond_1
    iget v2, p0, Lcom/dchoc/hud/HUDEdit;->mState:I

    const/4 v3, 0x3

    if-ne v2, v3, :cond_3

    if-eqz v1, :cond_3

    iget-object v2, p0, Lcom/dchoc/hud/HUDEdit;->mObjectTile:Lcom/dchoc/idead/isometric/IsometricTile;

    if-eqz v2, :cond_3

    invoke-direct {p0, v1}, Lcom/dchoc/hud/HUDEdit;->restoreObjectPosition(Lcom/dchoc/idead/isometric/IsometricObject;)V

    :cond_2
    :goto_0
    return-void

    :cond_3
    iget v2, p0, Lcom/dchoc/hud/HUDEdit;->mState:I

    const/4 v3, 0x4

    if-eq v2, v3, :cond_4

    iget v2, p0, Lcom/dchoc/hud/HUDEdit;->mState:I

    const/4 v3, 0x2

    if-ne v2, v3, :cond_2

    :cond_4
    if-eqz v1, :cond_2

    invoke-virtual {v0, v1, v4}, Lcom/dchoc/idead/isometric/IsometricScene;->removeObject(Lcom/dchoc/idead/isometric/IsometricObject;Z)V

    goto :goto_0
.end method

.method public changeState(I)V
    .locals 9

    const/4 v5, 0x5

    const/4 v8, 0x2

    const/4 v7, 0x3

    const/4 v0, 0x1

    const/4 v1, 0x0

    invoke-static {}, Lcom/dchoc/idead/isometric/IsometricUtils;->getScene()Lcom/dchoc/idead/isometric/IsometricScene;

    move-result-object v2

    invoke-virtual {v2}, Lcom/dchoc/idead/isometric/IsometricScene;->getSelectedObject()Lcom/dchoc/idead/isometric/IsometricObject;

    move-result-object v3

    if-eq p1, v5, :cond_1

    iget-object v4, p0, Lcom/dchoc/hud/HUDEdit;->mButtonAccept:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v4, v0}, Lcom/dchoc/hud/HUDButton;->setVisible(Z)V

    iget-object v4, p0, Lcom/dchoc/hud/HUDEdit;->mButtonAccept:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v4, v3}, Lcom/dchoc/hud/HUDButton;->setTargetObject(Lcom/dchoc/idead/isometric/IsometricObject;)V

    :goto_0
    packed-switch p1, :pswitch_data_0

    :cond_0
    :goto_1
    iput p1, p0, Lcom/dchoc/hud/HUDEdit;->mState:I

    return-void

    :cond_1
    iget-object v4, p0, Lcom/dchoc/hud/HUDEdit;->mButtonAccept:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v4, v1}, Lcom/dchoc/hud/HUDButton;->setVisible(Z)V

    goto :goto_0

    :pswitch_0
    invoke-virtual {v3}, Lcom/dchoc/idead/isometric/IsometricObject;->getItem()Lcom/dchoc/idead/items/Item;

    move-result-object v4

    invoke-virtual {v4}, Lcom/dchoc/idead/items/Item;->getType()I

    move-result v5

    const/16 v6, 0x93

    if-ne v5, v6, :cond_2

    invoke-virtual {v2, v3}, Lcom/dchoc/idead/isometric/IsometricScene;->isObjectRotateable(Lcom/dchoc/idead/isometric/IsometricObject;)Z

    move-result v0

    invoke-direct {p0, v0, v1, v1}, Lcom/dchoc/hud/HUDEdit;->enableButtons(ZZZ)V

    :goto_2
    invoke-virtual {v2, v8}, Lcom/dchoc/idead/isometric/IsometricScene;->changeState(I)V

    invoke-direct {p0, v3}, Lcom/dchoc/hud/HUDEdit;->storeObjectPosition(Lcom/dchoc/idead/isometric/IsometricObject;)V

    invoke-virtual {v2, v3}, Lcom/dchoc/idead/isometric/IsometricScene;->isObjectRotateable(Lcom/dchoc/idead/isometric/IsometricObject;)Z

    move-result v0

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/dchoc/hud/HUDEdit;->mTextStripe:Lcom/dchoc/hud/HUDAutoTextField;

    const/16 v1, 0xa05

    invoke-static {v7}, Lcom/dchoc/DCiDead;->getFont(I)Lcom/dchoc/imagefont/ImageFont;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/hud/HUDAutoTextField;->setText(ILcom/dchoc/imagefont/ImageFont;)V

    goto :goto_1

    :cond_2
    invoke-virtual {v4}, Lcom/dchoc/idead/items/Item;->getType()I

    move-result v4

    const/16 v5, 0x450

    if-ne v4, v5, :cond_3

    invoke-virtual {v2, v3}, Lcom/dchoc/idead/isometric/IsometricScene;->isObjectRotateable(Lcom/dchoc/idead/isometric/IsometricObject;)Z

    move-result v4

    invoke-direct {p0, v4, v1, v0}, Lcom/dchoc/hud/HUDEdit;->enableButtons(ZZZ)V

    goto :goto_2

    :cond_3
    invoke-virtual {v2, v3}, Lcom/dchoc/idead/isometric/IsometricScene;->isObjectRotateable(Lcom/dchoc/idead/isometric/IsometricObject;)Z

    move-result v1

    invoke-direct {p0, v1, v0, v0}, Lcom/dchoc/hud/HUDEdit;->enableButtons(ZZZ)V

    goto :goto_2

    :cond_4
    iget-object v0, p0, Lcom/dchoc/hud/HUDEdit;->mTextStripe:Lcom/dchoc/hud/HUDAutoTextField;

    const/16 v1, 0xa06

    invoke-static {v7}, Lcom/dchoc/DCiDead;->getFont(I)Lcom/dchoc/imagefont/ImageFont;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/hud/HUDAutoTextField;->setText(ILcom/dchoc/imagefont/ImageFont;)V

    goto :goto_1

    :pswitch_1
    iget v4, p0, Lcom/dchoc/hud/HUDEdit;->mState:I

    const/4 v5, 0x6

    if-eq v4, v5, :cond_5

    invoke-virtual {v2, v3}, Lcom/dchoc/idead/isometric/IsometricScene;->isObjectRotateable(Lcom/dchoc/idead/isometric/IsometricObject;)Z

    move-result v4

    if-eqz v4, :cond_5

    :goto_3
    invoke-direct {p0, v0, v1, v1}, Lcom/dchoc/hud/HUDEdit;->enableButtons(ZZZ)V

    invoke-virtual {v2, v8}, Lcom/dchoc/idead/isometric/IsometricScene;->changeState(I)V

    invoke-virtual {v2, v3}, Lcom/dchoc/idead/isometric/IsometricScene;->isObjectRotateable(Lcom/dchoc/idead/isometric/IsometricObject;)Z

    move-result v0

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcom/dchoc/hud/HUDEdit;->mTextStripe:Lcom/dchoc/hud/HUDAutoTextField;

    const/16 v1, 0xa07

    invoke-static {v7}, Lcom/dchoc/DCiDead;->getFont(I)Lcom/dchoc/imagefont/ImageFont;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/hud/HUDAutoTextField;->setText(ILcom/dchoc/imagefont/ImageFont;)V

    goto :goto_1

    :cond_5
    move v0, v1

    goto :goto_3

    :cond_6
    iget-object v0, p0, Lcom/dchoc/hud/HUDEdit;->mTextStripe:Lcom/dchoc/hud/HUDAutoTextField;

    const/16 v1, 0xa08

    invoke-static {v7}, Lcom/dchoc/DCiDead;->getFont(I)Lcom/dchoc/imagefont/ImageFont;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/hud/HUDAutoTextField;->setText(ILcom/dchoc/imagefont/ImageFont;)V

    goto/16 :goto_1

    :pswitch_2
    iget-object v3, p0, Lcom/dchoc/hud/HUDEdit;->mButtonAccept:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v3, v1}, Lcom/dchoc/hud/HUDButton;->setVisible(Z)V

    invoke-direct {p0, v1, v1, v1}, Lcom/dchoc/hud/HUDEdit;->enableButtons(ZZZ)V

    invoke-virtual {v2, v0}, Lcom/dchoc/idead/isometric/IsometricScene;->changeState(I)V

    const/4 v2, 0x6

    if-ne p1, v2, :cond_7

    invoke-static {}, Lcom/dchoc/idead/GameEngine;->getInstance()Lcom/dchoc/idead/GameEngine;

    move-result-object v2

    invoke-virtual {v2}, Lcom/dchoc/idead/GameEngine;->getNeighbor()Lcom/dchoc/idead/player/NeighborProfile;

    move-result-object v2

    sget-object v3, Lcom/dchoc/hud/HUDEdit;->smParams:[Ljava/lang/String;

    invoke-virtual {v2}, Lcom/dchoc/idead/player/NeighborProfile;->getName()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v3, v1

    sget-object v1, Lcom/dchoc/hud/HUDEdit;->smParams:[Ljava/lang/String;

    const-string v2, "200"

    aput-object v2, v1, v0

    const/16 v0, 0x6ba

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lcom/dchoc/hud/HUDEdit;->smParams:[Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/dchoc/toolkit/Toolkit;->replaceParameters(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/hud/HUDEdit;->mHireSelectionText:Ljava/lang/String;

    iget-object v0, p0, Lcom/dchoc/hud/HUDEdit;->mTextStripe:Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v1, p0, Lcom/dchoc/hud/HUDEdit;->mHireSelectionText:Ljava/lang/String;

    invoke-virtual {v0, v1, v7}, Lcom/dchoc/hud/HUDAutoTextField;->setText(Ljava/lang/String;I)V

    goto/16 :goto_1

    :cond_7
    if-ne p1, v5, :cond_0

    iget-object v0, p0, Lcom/dchoc/hud/HUDEdit;->mTextStripe:Lcom/dchoc/hud/HUDAutoTextField;

    const/16 v1, 0xa04

    invoke-static {v7}, Lcom/dchoc/DCiDead;->getFont(I)Lcom/dchoc/imagefont/ImageFont;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/hud/HUDAutoTextField;->setText(ILcom/dchoc/imagefont/ImageFont;)V

    goto/16 :goto_1

    :pswitch_data_0
    .packed-switch 0x2
        :pswitch_1
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_2
    .end packed-switch
.end method

.method public logicUpdate(I)V
    .locals 6

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-super {p0, p1}, Lcom/dchoc/hud/HUDCollection;->logicUpdate(I)V

    invoke-static {}, Lcom/dchoc/idead/isometric/IsometricUtils;->getScene()Lcom/dchoc/idead/isometric/IsometricScene;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricScene;->getSelectedObject()Lcom/dchoc/idead/isometric/IsometricObject;

    move-result-object v3

    iget v4, p0, Lcom/dchoc/hud/HUDEdit;->mState:I

    const/4 v5, 0x6

    if-ne v4, v5, :cond_3

    iget-object v0, p0, Lcom/dchoc/hud/HUDEdit;->mButtonAccept:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v0, v3}, Lcom/dchoc/hud/HUDButton;->setTargetObject(Lcom/dchoc/idead/isometric/IsometricObject;)V

    iget-object v4, p0, Lcom/dchoc/hud/HUDEdit;->mButtonAccept:Lcom/dchoc/hud/HUDButton;

    if-eqz v3, :cond_0

    move v0, v1

    :goto_0
    invoke-virtual {v4, v0}, Lcom/dchoc/hud/HUDButton;->setVisible(Z)V

    iget-object v4, p0, Lcom/dchoc/hud/HUDEdit;->mButtonAccept:Lcom/dchoc/hud/HUDButton;

    if-eqz v3, :cond_1

    iget-object v0, p0, Lcom/dchoc/hud/HUDEdit;->mHireNeighbor:Lcom/dchoc/idead/servlets/HireNeighbor;

    invoke-virtual {v0}, Lcom/dchoc/idead/servlets/HireNeighbor;->isWaitingForResponse()Z

    move-result v0

    if-nez v0, :cond_1

    move v0, v1

    :goto_1
    invoke-virtual {v4, v0}, Lcom/dchoc/hud/HUDButton;->setEnabled(Z)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDEdit;->mButtonCancel:Lcom/dchoc/hud/HUDButton;

    iget-object v3, p0, Lcom/dchoc/hud/HUDEdit;->mHireNeighbor:Lcom/dchoc/idead/servlets/HireNeighbor;

    invoke-virtual {v3}, Lcom/dchoc/idead/servlets/HireNeighbor;->isWaitingForResponse()Z

    move-result v3

    if-nez v3, :cond_2

    :goto_2
    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDButton;->setEnabled(Z)V

    :goto_3
    return-void

    :cond_0
    move v0, v2

    goto :goto_0

    :cond_1
    move v0, v2

    goto :goto_1

    :cond_2
    move v1, v2

    goto :goto_2

    :cond_3
    iget-object v1, p0, Lcom/dchoc/hud/HUDEdit;->mButtonAccept:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricScene;->isSelectedObjectAtValidPosition()Z

    move-result v0

    invoke-virtual {v1, v0}, Lcom/dchoc/hud/HUDButton;->setEnabled(Z)V

    goto :goto_3
.end method
