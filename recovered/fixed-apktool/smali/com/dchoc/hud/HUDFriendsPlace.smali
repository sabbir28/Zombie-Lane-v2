.class public Lcom/dchoc/hud/HUDFriendsPlace;
.super Lcom/dchoc/hud/HUDCollection;


# static fields
.field public static final BUTTON_CANCEL:I = 0x3

.field public static final BUTTON_HOME:I = 0x2

.field public static final BUTTON_NEXT:I = 0x1

.field public static final BUTTON_PREVIOUS:I = 0x0

.field private static final CANCEL_BUTTON:Ljava/lang/String; = "Visit Friend Cancel"

.field public static final COLLISION_CANCEL:I = 0x5

.field public static final COLLISION_GIFT:I = 0x2

.field public static final COLLISION_HOME:I = 0x4

.field public static final COLLISION_NEIGHBOR:I = 0x3

.field public static final COLLISION_NEXT:I = 0x1

.field public static final COLLISION_PREVIOUS:I = 0x0

.field private static final HOME_BUTTON:Ljava/lang/String; = "Return Home"

.field private static final LEFT_BUTTON:Ljava/lang/String; = "Visit Friend Left"

.field private static final RIGHT_BUTTON:Ljava/lang/String; = "Visit Friend Right"


# instance fields
.field private mButtonCancel:Lcom/dchoc/hud/HUDButton;

.field private mButtonGift:Lcom/dchoc/hud/HUDButton;

.field private mButtonHome:Lcom/dchoc/hud/HUDButtonWithOrangeLabel;

.field private mButtonNext:Lcom/dchoc/hud/HUDButton;

.field private mButtonPrevious:Lcom/dchoc/hud/HUDButton;

.field private mButtonTracking:[Lcom/dchoc/idead/tracking/ButtonPressedEvent;

.field private mImageBackground:Lcom/dchoc/hud/HUDImage;

.field private mNeighbor:Lcom/dchoc/idead/player/NeighborProfile;

.field private mTextNeighbor:Lcom/dchoc/hud/HUDAutoTextField;


# direct methods
.method protected constructor <init>()V
    .locals 8

    invoke-direct {p0}, Lcom/dchoc/hud/HUDCollection;-><init>()V

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v6

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    move-result v7

    new-instance v0, Lcom/dchoc/hud/HUDImage;

    const v1, 0x138da

    invoke-direct {v0, v1, v6, v7}, Lcom/dchoc/hud/HUDImage;-><init>(III)V

    iput-object v0, p0, Lcom/dchoc/hud/HUDFriendsPlace;->mImageBackground:Lcom/dchoc/hud/HUDImage;

    iget-object v0, p0, Lcom/dchoc/hud/HUDFriendsPlace;->mImageBackground:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {p0, v0}, Lcom/dchoc/hud/HUDFriendsPlace;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDFriendsPlace;->mImageBackground:Lcom/dchoc/hud/HUDImage;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDImage;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v3

    new-instance v0, Lcom/dchoc/hud/HUDButton;

    const/4 v1, 0x1

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v2

    add-int/2addr v2, v6

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v3

    add-int/2addr v3, v7

    const v4, 0x1243a

    const/4 v5, -0x1

    invoke-direct/range {v0 .. v5}, Lcom/dchoc/hud/HUDButton;-><init>(IIIIB)V

    iput-object v0, p0, Lcom/dchoc/hud/HUDFriendsPlace;->mButtonNext:Lcom/dchoc/hud/HUDButton;

    iget-object v0, p0, Lcom/dchoc/hud/HUDFriendsPlace;->mButtonNext:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {p0, v0}, Lcom/dchoc/hud/HUDFriendsPlace;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDFriendsPlace;->mImageBackground:Lcom/dchoc/hud/HUDImage;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDImage;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v3

    new-instance v0, Lcom/dchoc/hud/HUDButton;

    const/4 v1, 0x0

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v2

    add-int/2addr v2, v6

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v3

    add-int/2addr v3, v7

    const v4, 0x12442

    const/4 v5, -0x1

    invoke-direct/range {v0 .. v5}, Lcom/dchoc/hud/HUDButton;-><init>(IIIIB)V

    iput-object v0, p0, Lcom/dchoc/hud/HUDFriendsPlace;->mButtonPrevious:Lcom/dchoc/hud/HUDButton;

    iget-object v0, p0, Lcom/dchoc/hud/HUDFriendsPlace;->mButtonPrevious:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {p0, v0}, Lcom/dchoc/hud/HUDFriendsPlace;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDFriendsPlace;->mImageBackground:Lcom/dchoc/hud/HUDImage;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDImage;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v3

    new-instance v0, Lcom/dchoc/hud/HUDButtonWithOrangeLabel;

    const/4 v1, 0x2

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v2

    add-int/2addr v2, v6

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v3

    add-int/2addr v3, v7

    const v4, 0x1228e

    const/4 v5, -0x1

    invoke-direct/range {v0 .. v5}, Lcom/dchoc/hud/HUDButtonWithOrangeLabel;-><init>(IIIIB)V

    iput-object v0, p0, Lcom/dchoc/hud/HUDFriendsPlace;->mButtonHome:Lcom/dchoc/hud/HUDButtonWithOrangeLabel;

    iget-object v0, p0, Lcom/dchoc/hud/HUDFriendsPlace;->mButtonHome:Lcom/dchoc/hud/HUDButtonWithOrangeLabel;

    invoke-virtual {p0, v0}, Lcom/dchoc/hud/HUDFriendsPlace;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDFriendsPlace;->mImageBackground:Lcom/dchoc/hud/HUDImage;

    const/4 v1, 0x5

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDImage;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v3

    new-instance v0, Lcom/dchoc/hud/HUDButton;

    const/4 v1, 0x3

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v2

    add-int/2addr v2, v6

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v3

    add-int/2addr v3, v7

    const v4, 0x1227e

    const/16 v5, 0xc

    invoke-direct/range {v0 .. v5}, Lcom/dchoc/hud/HUDButton;-><init>(IIIIB)V

    iput-object v0, p0, Lcom/dchoc/hud/HUDFriendsPlace;->mButtonCancel:Lcom/dchoc/hud/HUDButton;

    iget-object v0, p0, Lcom/dchoc/hud/HUDFriendsPlace;->mButtonCancel:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {p0, v0}, Lcom/dchoc/hud/HUDFriendsPlace;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDFriendsPlace;->mImageBackground:Lcom/dchoc/hud/HUDImage;

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDImage;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    new-instance v1, Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v2

    add-int/2addr v2, v6

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v3

    add-int/2addr v3, v7

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v4

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v0

    invoke-direct {v1, v2, v3, v4, v0}, Lcom/dchoc/hud/HUDAutoTextField;-><init>(IIII)V

    iput-object v1, p0, Lcom/dchoc/hud/HUDFriendsPlace;->mTextNeighbor:Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v0, p0, Lcom/dchoc/hud/HUDFriendsPlace;->mTextNeighbor:Lcom/dchoc/hud/HUDAutoTextField;

    const/4 v1, 0x1

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/hud/HUDAutoTextField;->setCentered(ZZ)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDFriendsPlace;->mTextNeighbor:Lcom/dchoc/hud/HUDAutoTextField;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDAutoTextField;->setSplitUsingWidth(Z)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDFriendsPlace;->mTextNeighbor:Lcom/dchoc/hud/HUDAutoTextField;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDAutoTextField;->setScaleToFit(Z)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDFriendsPlace;->mTextNeighbor:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {p0, v0}, Lcom/dchoc/hud/HUDFriendsPlace;->addObject(Lcom/dchoc/hud/HUDObject;)V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/dchoc/hud/HUDFriendsPlace;->mNeighbor:Lcom/dchoc/idead/player/NeighborProfile;

    const/4 v0, 0x4

    new-array v0, v0, [Lcom/dchoc/idead/tracking/ButtonPressedEvent;

    const/4 v1, 0x0

    new-instance v2, Lcom/dchoc/idead/tracking/ButtonPressedEvent;

    const-string v3, "Visit Friend Left"

    invoke-direct {v2, v3}, Lcom/dchoc/idead/tracking/ButtonPressedEvent;-><init>(Ljava/lang/String;)V

    aput-object v2, v0, v1

    const/4 v1, 0x1

    new-instance v2, Lcom/dchoc/idead/tracking/ButtonPressedEvent;

    const-string v3, "Visit Friend Right"

    invoke-direct {v2, v3}, Lcom/dchoc/idead/tracking/ButtonPressedEvent;-><init>(Ljava/lang/String;)V

    aput-object v2, v0, v1

    const/4 v1, 0x2

    new-instance v2, Lcom/dchoc/idead/tracking/ButtonPressedEvent;

    const-string v3, "Return Home"

    invoke-direct {v2, v3}, Lcom/dchoc/idead/tracking/ButtonPressedEvent;-><init>(Ljava/lang/String;)V

    aput-object v2, v0, v1

    const/4 v1, 0x3

    new-instance v2, Lcom/dchoc/idead/tracking/ButtonPressedEvent;

    const-string v3, "Visit Friend Cancel"

    invoke-direct {v2, v3}, Lcom/dchoc/idead/tracking/ButtonPressedEvent;-><init>(Ljava/lang/String;)V

    aput-object v2, v0, v1

    iput-object v0, p0, Lcom/dchoc/hud/HUDFriendsPlace;->mButtonTracking:[Lcom/dchoc/idead/tracking/ButtonPressedEvent;

    return-void
.end method

.method private visitNeighbor(I)V
    .locals 5

    invoke-static {}, Lcom/dchoc/idead/GameEngine;->getInstance()Lcom/dchoc/idead/GameEngine;

    move-result-object v2

    invoke-virtual {v2}, Lcom/dchoc/idead/GameEngine;->getNeighbor()Lcom/dchoc/idead/player/NeighborProfile;

    move-result-object v1

    const/16 v0, 0x12

    invoke-static {v0}, Lcom/dchoc/hud/WindowManager;->getWindow(I)Lcom/dchoc/windows/Window;

    move-result-object v0

    check-cast v0, Lcom/dchoc/windows/WindowSocial;

    invoke-virtual {v0}, Lcom/dchoc/windows/WindowSocial;->getNeighbors()Ljava/util/Vector;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/Vector;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/player/NeighborProfile;

    goto :goto_0

    :cond_0
    if-eqz v1, :cond_1

    invoke-virtual {v3}, Ljava/util/Vector;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2

    :cond_1
    :goto_1
    return-void

    :cond_2
    invoke-virtual {v3, v1}, Ljava/util/Vector;->indexOf(Ljava/lang/Object;)I

    move-result v0

    add-int/2addr v0, p1

    invoke-virtual {v3}, Ljava/util/Vector;->size()I

    move-result v1

    if-lt v0, v1, :cond_4

    const/4 v0, 0x0

    invoke-virtual {v3, v0}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/player/NeighborProfile;

    move-object v1, v0

    :goto_2
    invoke-virtual {v1}, Lcom/dchoc/idead/player/NeighborProfile;->isWifiFriend()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-virtual {v1}, Lcom/dchoc/idead/player/NeighborProfile;->getName()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_3

    invoke-static {}, Lcom/dchoc/DCiDead;->getNeighboursNames()Ljava/util/HashMap;

    move-result-object v0

    invoke-virtual {v1}, Lcom/dchoc/idead/player/NeighborProfile;->getUserID()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v1, v0}, Lcom/dchoc/idead/player/NeighborProfile;->setName(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_3

    const-string v0, "Neighbor"

    :cond_3
    invoke-virtual {v2, v1}, Lcom/dchoc/idead/GameEngine;->visitNeighbor(Lcom/dchoc/idead/player/NeighborProfile;)V

    goto :goto_1

    :cond_4
    if-gez v0, :cond_5

    invoke-virtual {v3}, Ljava/util/Vector;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {v3, v0}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/player/NeighborProfile;

    move-object v1, v0

    goto :goto_2

    :cond_5
    invoke-virtual {v3, v0}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/player/NeighborProfile;

    move-object v1, v0

    goto :goto_2
.end method


# virtual methods
.method public callback(I)V
    .locals 2

    const/4 v1, 0x1

    packed-switch p1, :pswitch_data_0

    :cond_0
    :goto_0
    iget-object v0, p0, Lcom/dchoc/hud/HUDFriendsPlace;->mButtonTracking:[Lcom/dchoc/idead/tracking/ButtonPressedEvent;

    aget-object v0, v0, p1

    invoke-virtual {v0}, Lcom/dchoc/idead/tracking/ButtonPressedEvent;->trackEvent()V

    return-void

    :pswitch_0
    const/4 v0, -0x1

    invoke-direct {p0, v0}, Lcom/dchoc/hud/HUDFriendsPlace;->visitNeighbor(I)V

    goto :goto_0

    :pswitch_1
    invoke-direct {p0, v1}, Lcom/dchoc/hud/HUDFriendsPlace;->visitNeighbor(I)V

    goto :goto_0

    :pswitch_2
    const-string v0, "AJ"

    const-string v1, "HUDFriendsPlace$callback BUTTON_HOME"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {}, Lcom/dchoc/idead/GameEngine;->getInstance()Lcom/dchoc/idead/GameEngine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/GameEngine;->returnHome()V

    goto :goto_0

    :pswitch_3
    invoke-static {}, Lcom/dchoc/idead/isometric/IsometricUtils;->getScene()Lcom/dchoc/idead/isometric/IsometricScene;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricScene;->getPlayer()Lcom/dchoc/idead/characters/PlayerCharacter;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0, v1}, Lcom/dchoc/idead/characters/PlayerCharacter;->cancelActions(Z)V

    goto :goto_0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
        :pswitch_2
        :pswitch_3
    .end packed-switch
.end method

.method public logicUpdate(I)V
    .locals 2

    invoke-super {p0, p1}, Lcom/dchoc/hud/HUDCollection;->logicUpdate(I)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDFriendsPlace;->mNeighbor:Lcom/dchoc/idead/player/NeighborProfile;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/dchoc/hud/HUDFriendsPlace;->mButtonHome:Lcom/dchoc/hud/HUDButtonWithOrangeLabel;

    iget-object v0, p0, Lcom/dchoc/hud/HUDFriendsPlace;->mNeighbor:Lcom/dchoc/idead/player/NeighborProfile;

    invoke-virtual {v0}, Lcom/dchoc/idead/player/NeighborProfile;->getActionsLeft()I

    move-result v0

    if-nez v0, :cond_1

    const/4 v0, 0x1

    :goto_0
    invoke-virtual {v1, v0}, Lcom/dchoc/hud/HUDButtonWithOrangeLabel;->setOrangeLabelVisible(Z)V

    :cond_0
    return-void

    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public setNeighbor(Lcom/dchoc/idead/player/NeighborProfile;)V
    .locals 8

    const/4 v3, 0x1

    const/4 v2, 0x0

    if-nez p1, :cond_0

    :goto_0
    return-void

    :cond_0
    iput-object p1, p0, Lcom/dchoc/hud/HUDFriendsPlace;->mNeighbor:Lcom/dchoc/idead/player/NeighborProfile;

    iget-object v0, p0, Lcom/dchoc/hud/HUDFriendsPlace;->mTextNeighbor:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {p1}, Lcom/dchoc/idead/player/NeighborProfile;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2}, Lcom/dchoc/DCiDead;->getFont(I)Lcom/dchoc/imagefont/ImageFont;

    move-result-object v4

    invoke-virtual {v0, v1, v4}, Lcom/dchoc/hud/HUDAutoTextField;->setText(Ljava/lang/String;Lcom/dchoc/imagefont/ImageFont;)V

    const/16 v0, 0x12

    invoke-static {v0}, Lcom/dchoc/hud/WindowManager;->getWindow(I)Lcom/dchoc/windows/Window;

    move-result-object v0

    check-cast v0, Lcom/dchoc/windows/WindowSocial;

    invoke-virtual {v0}, Lcom/dchoc/windows/WindowSocial;->getNeighbors()Ljava/util/Vector;

    move-result-object v4

    invoke-virtual {p1}, Lcom/dchoc/idead/player/NeighborProfile;->getGifts()Ljava/util/Vector;

    move-result-object v5

    move v1, v2

    :goto_1
    invoke-virtual {v5}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_2

    const/4 v0, 0x4

    if-ge v1, v0, :cond_2

    invoke-virtual {v5, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/player/NeighborGift;

    invoke-virtual {v0}, Lcom/dchoc/idead/player/NeighborGift;->getGiftItem()Lcom/dchoc/idead/items/GiftItem;

    move-result-object v6

    invoke-virtual {v6}, Lcom/dchoc/idead/items/GiftItem;->isLockedByLevel()Z

    move-result v7

    if-nez v7, :cond_1

    invoke-virtual {v6}, Lcom/dchoc/idead/items/GiftItem;->isLockedByMission()Z

    move-result v6

    if-nez v6, :cond_1

    invoke-virtual {v0}, Lcom/dchoc/idead/player/NeighborGift;->isSent()Z

    move-result v6

    if-nez v6, :cond_1

    invoke-virtual {v0}, Lcom/dchoc/idead/player/NeighborGift;->isSending()Z

    move-result v0

    if-nez v0, :cond_1

    :cond_1
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_1

    :cond_2
    iget-object v1, p0, Lcom/dchoc/hud/HUDFriendsPlace;->mButtonNext:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v4}, Ljava/util/Vector;->size()I

    move-result v0

    if-le v0, v3, :cond_3

    move v0, v3

    :goto_2
    invoke-virtual {v1, v0}, Lcom/dchoc/hud/HUDButton;->setEnabled(Z)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDFriendsPlace;->mButtonPrevious:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v4}, Ljava/util/Vector;->size()I

    move-result v1

    if-le v1, v3, :cond_4

    :goto_3
    invoke-virtual {v0, v3}, Lcom/dchoc/hud/HUDButton;->setEnabled(Z)V

    goto :goto_0

    :cond_3
    move v0, v2

    goto :goto_2

    :cond_4
    move v3, v2

    goto :goto_3
.end method
