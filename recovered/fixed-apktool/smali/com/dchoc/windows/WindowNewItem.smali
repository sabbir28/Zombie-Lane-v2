.class public final Lcom/dchoc/windows/WindowNewItem;
.super Lcom/dchoc/windows/Window;


# static fields
.field private static final COLLISION_ID_ITEM:I = 0x6

.field private static mButtonEquip:Lcom/dchoc/hud/HUDButton;

.field private static mButtonStore:Lcom/dchoc/hud/HUDButton;

.field private static mItem:Lcom/dchoc/idead/items/Item;

.field private static mItemSlot:Lcom/dchoc/hud/HUDSlot;

.field private static mRectangleBackground:Lcom/dchoc/hud/RoundRectangle;

.field private static mTitle:Lcom/dchoc/hud/HUDAutoTextField;


# direct methods
.method public constructor <init>()V
    .locals 5

    const/4 v4, 0x6

    const/4 v3, 0x1

    invoke-direct {p0}, Lcom/dchoc/windows/Window;-><init>()V

    const v0, 0x1390a

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/windows/WindowNewItem;->mBackground:Lcom/dchoc/spriteobject/SpriteObject;

    const v0, 0x139ec

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/windows/WindowNewItem;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {p0}, Lcom/dchoc/windows/WindowNewItem;->initCollisions()V

    new-instance v0, Lcom/dchoc/hud/RoundRectangle;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/dchoc/hud/RoundRectangle;-><init>(I)V

    sput-object v0, Lcom/dchoc/windows/WindowNewItem;->mRectangleBackground:Lcom/dchoc/hud/RoundRectangle;

    sget-object v0, Lcom/dchoc/windows/WindowNewItem;->mRectangleBackground:Lcom/dchoc/hud/RoundRectangle;

    invoke-virtual {p0, v4}, Lcom/dchoc/windows/WindowNewItem;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/RoundRectangle;->setSizes(Lcom/dchoc/spriteobject/CollisionBox;)V

    new-instance v0, Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {p0, v3}, Lcom/dchoc/windows/WindowNewItem;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/dchoc/hud/HUDAutoTextField;-><init>(Lcom/dchoc/spriteobject/CollisionBox;)V

    sput-object v0, Lcom/dchoc/windows/WindowNewItem;->mTitle:Lcom/dchoc/hud/HUDAutoTextField;

    sget-object v0, Lcom/dchoc/windows/WindowNewItem;->mTitle:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v3, v3}, Lcom/dchoc/hud/HUDAutoTextField;->setCentered(ZZ)V

    sget-object v0, Lcom/dchoc/windows/WindowNewItem;->mTitle:Lcom/dchoc/hud/HUDAutoTextField;

    const/16 v1, 0x69c

    const/4 v2, 0x5

    invoke-static {v2}, Lcom/dchoc/DCiDead;->getFont(I)Lcom/dchoc/imagefont/ImageFont;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/hud/HUDAutoTextField;->setText(ILcom/dchoc/imagefont/ImageFont;)V

    new-instance v0, Lcom/dchoc/hud/HUDSlot;

    invoke-direct {v0}, Lcom/dchoc/hud/HUDSlot;-><init>()V

    sput-object v0, Lcom/dchoc/windows/WindowNewItem;->mItemSlot:Lcom/dchoc/hud/HUDSlot;

    sget-object v0, Lcom/dchoc/windows/WindowNewItem;->mItemSlot:Lcom/dchoc/hud/HUDSlot;

    invoke-virtual {v0, v3}, Lcom/dchoc/hud/HUDSlot;->disableButton(Z)V

    sget-object v0, Lcom/dchoc/windows/WindowNewItem;->mItemSlot:Lcom/dchoc/hud/HUDSlot;

    invoke-virtual {v0, v3}, Lcom/dchoc/hud/HUDSlot;->setExternalButton(Z)V

    new-instance v0, Lcom/dchoc/hud/HUDButton;

    const/16 v1, 0x3e80

    iget-object v2, p0, Lcom/dchoc/windows/WindowNewItem;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v3, 0xa

    invoke-virtual {v2, v3}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    invoke-direct {v0, v1, v2, v4}, Lcom/dchoc/hud/HUDButton;-><init>(ILcom/dchoc/spriteobject/CollisionBox;I)V

    sput-object v0, Lcom/dchoc/windows/WindowNewItem;->mButtonStore:Lcom/dchoc/hud/HUDButton;

    new-instance v0, Lcom/dchoc/hud/HUDButton;

    const/16 v1, 0x3e81

    iget-object v2, p0, Lcom/dchoc/windows/WindowNewItem;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v3, 0xb

    invoke-virtual {v2, v3}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    const/4 v3, 0x3

    invoke-direct {v0, v1, v2, v3}, Lcom/dchoc/hud/HUDButton;-><init>(ILcom/dchoc/spriteobject/CollisionBox;I)V

    sput-object v0, Lcom/dchoc/windows/WindowNewItem;->mButtonEquip:Lcom/dchoc/hud/HUDButton;

    sget-object v0, Lcom/dchoc/windows/WindowNewItem;->mButtonStore:Lcom/dchoc/hud/HUDButton;

    const/16 v1, 0x68d

    invoke-static {v1}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDButton;->setText(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowNewItem;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowNewItem;->mRectangleBackground:Lcom/dchoc/hud/RoundRectangle;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowNewItem;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowNewItem;->mTitle:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowNewItem;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowNewItem;->mItemSlot:Lcom/dchoc/hud/HUDSlot;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowNewItem;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowNewItem;->mButtonStore:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowNewItem;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowNewItem;->mButtonEquip:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    return-void
.end method


# virtual methods
.method public callback(I)V
    .locals 4

    iget v0, p0, Lcom/dchoc/windows/WindowNewItem;->mState:I

    if-nez v0, :cond_0

    packed-switch p1, :pswitch_data_0

    :cond_0
    :goto_0
    return-void

    :pswitch_0
    sget-object v0, Lcom/dchoc/windows/WindowNewItem;->mItem:Lcom/dchoc/idead/items/Item;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/Item;->getType()I

    move-result v0

    sparse-switch v0, :sswitch_data_0

    sget-object v0, Lcom/dchoc/windows/WindowNewItem;->mItem:Lcom/dchoc/idead/items/Item;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/dchoc/idead/player/PlayerProfile;->useItem(Lcom/dchoc/idead/items/Item;Z)Z

    invoke-static {}, Lcom/dchoc/hud/WindowManager;->closeWindow()V

    goto :goto_0

    :sswitch_0
    invoke-static {}, Lcom/dchoc/hud/WindowManager;->closeWindow()V

    invoke-static {}, Lcom/dchoc/idead/GameEngine;->getInstance()Lcom/dchoc/idead/GameEngine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/GameEngine;->getScene()Lcom/dchoc/idead/isometric/IsometricScene;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricScene;->getTileAtCenterOfScreen()Lcom/dchoc/idead/isometric/IsometricTile;

    move-result-object v1

    sget-object v2, Lcom/dchoc/windows/WindowNewItem;->mItem:Lcom/dchoc/idead/items/Item;

    invoke-virtual {v1}, Lcom/dchoc/idead/isometric/IsometricTile;->getX()F

    move-result v3

    invoke-virtual {v1}, Lcom/dchoc/idead/isometric/IsometricTile;->getY()F

    move-result v1

    invoke-virtual {v0, v2, v3, v1}, Lcom/dchoc/idead/isometric/IsometricScene;->createObject(Lcom/dchoc/idead/items/Item;FF)Lcom/dchoc/idead/isometric/IsometricObject;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/dchoc/idead/isometric/IsometricScene;->setSelectedObject(Lcom/dchoc/idead/isometric/IsometricObject;)V

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricScene;->checkSelectedObjectAtValidPosition()V

    const/4 v0, 0x3

    invoke-static {v0}, Lcom/dchoc/hud/HUD;->changeState(I)V

    goto :goto_0

    :pswitch_1
    invoke-static {}, Lcom/dchoc/hud/WindowManager;->closeWindow()V

    goto :goto_0

    nop

    :pswitch_data_0
    .packed-switch 0x3e80
        :pswitch_1
        :pswitch_0
    .end packed-switch

    :sswitch_data_0
    .sparse-switch
        0x93 -> :sswitch_0
        0x195 -> :sswitch_0
        0x450 -> :sswitch_0
        0x62f -> :sswitch_0
    .end sparse-switch
.end method

.method public setItem(Lcom/dchoc/idead/items/Item;)V
    .locals 8

    const/16 v7, 0xa

    const/4 v6, 0x1

    const/4 v5, 0x6

    sput-object p1, Lcom/dchoc/windows/WindowNewItem;->mItem:Lcom/dchoc/idead/items/Item;

    sget-object v0, Lcom/dchoc/windows/WindowNewItem;->mItemSlot:Lcom/dchoc/hud/HUDSlot;

    invoke-virtual {v0, p1, p0}, Lcom/dchoc/hud/HUDSlot;->init(Ljava/lang/Object;Lcom/dchoc/hud/HUDObject;)V

    sget-object v0, Lcom/dchoc/windows/WindowNewItem;->mItemSlot:Lcom/dchoc/hud/HUDSlot;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDSlot;->setRemoveMissionAndLevelLocks()V

    invoke-virtual {p0, v5}, Lcom/dchoc/windows/WindowNewItem;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    sget-object v1, Lcom/dchoc/windows/WindowNewItem;->mItemSlot:Lcom/dchoc/hud/HUDSlot;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v2

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v3

    sget-object v4, Lcom/dchoc/windows/WindowNewItem;->mItemSlot:Lcom/dchoc/hud/HUDSlot;

    invoke-virtual {v4}, Lcom/dchoc/hud/HUDSlot;->getWidth()I

    move-result v4

    sub-int/2addr v3, v4

    div-int/lit8 v3, v3, 0x2

    add-int/2addr v2, v3

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v3

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v0

    sget-object v4, Lcom/dchoc/windows/WindowNewItem;->mItemSlot:Lcom/dchoc/hud/HUDSlot;

    invoke-virtual {v4}, Lcom/dchoc/hud/HUDSlot;->getHeight()I

    move-result v4

    sub-int/2addr v0, v4

    div-int/lit8 v0, v0, 0x2

    add-int/2addr v0, v3

    invoke-virtual {v1, v2, v0}, Lcom/dchoc/hud/HUDSlot;->setPosition(II)V

    sget-object v0, Lcom/dchoc/windows/WindowNewItem;->mItem:Lcom/dchoc/idead/items/Item;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/Item;->getType()I

    move-result v0

    sparse-switch v0, :sswitch_data_0

    sget-object v0, Lcom/dchoc/windows/WindowNewItem;->mButtonEquip:Lcom/dchoc/hud/HUDButton;

    const/16 v1, 0x86

    invoke-static {v1}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDButton;->setText(Ljava/lang/String;)V

    :goto_0
    invoke-virtual {p1}, Lcom/dchoc/idead/items/Item;->getType()I

    move-result v0

    sparse-switch v0, :sswitch_data_1

    sget-object v0, Lcom/dchoc/windows/WindowNewItem;->mButtonEquip:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v0, v6}, Lcom/dchoc/hud/HUDButton;->setVisible(Z)V

    sget-object v0, Lcom/dchoc/windows/WindowNewItem;->mButtonStore:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v0, v5}, Lcom/dchoc/hud/HUDButton;->changeStyle(I)V

    sget-object v0, Lcom/dchoc/windows/WindowNewItem;->mButtonStore:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v0, v6}, Lcom/dchoc/hud/HUDButton;->setVisible(Z)V

    sget-object v0, Lcom/dchoc/windows/WindowNewItem;->mButtonStore:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {p0, v7}, Lcom/dchoc/windows/WindowNewItem;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDButton;->setPosition(Lcom/dchoc/spriteobject/CollisionBox;)V

    :goto_1
    return-void

    :sswitch_0
    sget-object v0, Lcom/dchoc/windows/WindowNewItem;->mButtonEquip:Lcom/dchoc/hud/HUDButton;

    const/16 v1, 0x68f

    invoke-static {v1}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDButton;->setText(Ljava/lang/String;)V

    goto :goto_0

    :sswitch_1
    sget-object v0, Lcom/dchoc/windows/WindowNewItem;->mButtonEquip:Lcom/dchoc/hud/HUDButton;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDButton;->setVisible(Z)V

    sget-object v0, Lcom/dchoc/windows/WindowNewItem;->mButtonStore:Lcom/dchoc/hud/HUDButton;

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDButton;->changeStyle(I)V

    sget-object v0, Lcom/dchoc/windows/WindowNewItem;->mButtonStore:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v0, v6}, Lcom/dchoc/hud/HUDButton;->setVisible(Z)V

    sget-object v0, Lcom/dchoc/windows/WindowNewItem;->mButtonStore:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {p0, v5}, Lcom/dchoc/windows/WindowNewItem;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v1

    invoke-virtual {p0, v5}, Lcom/dchoc/windows/WindowNewItem;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v2

    sget-object v3, Lcom/dchoc/windows/WindowNewItem;->mButtonStore:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v3}, Lcom/dchoc/hud/HUDButton;->getWidth()I

    move-result v3

    sub-int/2addr v2, v3

    div-int/lit8 v2, v2, 0x2

    add-int/2addr v1, v2

    invoke-virtual {p0, v7}, Lcom/dchoc/windows/WindowNewItem;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/hud/HUDButton;->setPosition(II)V

    goto :goto_1

    :sswitch_data_0
    .sparse-switch
        0x65 -> :sswitch_0
        0x93 -> :sswitch_0
        0x195 -> :sswitch_0
        0x450 -> :sswitch_0
        0x62f -> :sswitch_0
    .end sparse-switch

    :sswitch_data_1
    .sparse-switch
        0x2f -> :sswitch_1
        0x779 -> :sswitch_1
    .end sparse-switch
.end method
