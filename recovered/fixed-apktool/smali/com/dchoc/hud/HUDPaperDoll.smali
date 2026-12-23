.class public Lcom/dchoc/hud/HUDPaperDoll;
.super Lcom/dchoc/hud/HUDCollection;


# static fields
.field public static final BUTTON_SWITCH:I = 0x0

.field public static final PAPERDOLL_DOG_COLLISION:I = 0x4d

.field public static final PAPERDOLL_FEMALE_COLLISION:I = 0x58

.field public static final PAPERDOLL_MALE_COLLISION:I = 0x6

.field private static final SWITCH_BUTTON_NAME:Ljava/lang/String; = "Switch_weapon"

.field public static final WEAPON_SWITCH_COLLISION:I = 0x63


# instance fields
.field private mAmmoCounter:Lcom/dchoc/hud/HUDCounter;

.field private mButtonSwitch:Lcom/dchoc/hud/HUDButton;

.field private mImageBackground:Lcom/dchoc/hud/HUDImage;

.field private mLayout:Lcom/dchoc/spriteobject/SpriteObject;

.field private mTrackingEvent:Lcom/dchoc/idead/tracking/ButtonPressedEvent;


# direct methods
.method protected constructor <init>()V
    .locals 8

    const/4 v1, 0x0

    invoke-direct {p0}, Lcom/dchoc/hud/HUDCollection;-><init>()V

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    move-result v6

    const v0, 0x10074

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/hud/HUDPaperDoll;->mLayout:Lcom/dchoc/spriteobject/SpriteObject;

    new-instance v0, Lcom/dchoc/hud/HUDImage;

    const v2, 0x13a1f

    invoke-static {v2}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v2

    invoke-direct {v0, v2, v1, v6, v1}, Lcom/dchoc/hud/HUDImage;-><init>(Lcom/dchoc/spriteobject/SpriteObject;IIZ)V

    iput-object v0, p0, Lcom/dchoc/hud/HUDPaperDoll;->mImageBackground:Lcom/dchoc/hud/HUDImage;

    iget-object v0, p0, Lcom/dchoc/hud/HUDPaperDoll;->mImageBackground:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {p0, v0}, Lcom/dchoc/hud/HUDPaperDoll;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDPaperDoll;->mLayout:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v2, 0x63

    invoke-virtual {v0, v2}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v3

    new-instance v0, Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v2

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v3

    add-int/2addr v3, v6

    const v4, 0x1340c

    const/16 v5, 0x15

    invoke-direct/range {v0 .. v5}, Lcom/dchoc/hud/HUDButton;-><init>(IIIIB)V

    iput-object v0, p0, Lcom/dchoc/hud/HUDPaperDoll;->mButtonSwitch:Lcom/dchoc/hud/HUDButton;

    iget-object v0, p0, Lcom/dchoc/hud/HUDPaperDoll;->mButtonSwitch:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {p0, v0}, Lcom/dchoc/hud/HUDPaperDoll;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDPaperDoll;->mButtonSwitch:Lcom/dchoc/hud/HUDButton;

    const-string v2, "Switch_weapon"

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDButton;->setTrackingEvent(Ljava/lang/String;)V

    new-instance v2, Lcom/dchoc/hud/HUDCounter;

    const/4 v3, 0x4

    const v4, 0x138ca

    const/16 v7, 0x17

    move v5, v1

    invoke-direct/range {v2 .. v7}, Lcom/dchoc/hud/HUDCounter;-><init>(IIIIB)V

    iput-object v2, p0, Lcom/dchoc/hud/HUDPaperDoll;->mAmmoCounter:Lcom/dchoc/hud/HUDCounter;

    iget-object v0, p0, Lcom/dchoc/hud/HUDPaperDoll;->mAmmoCounter:Lcom/dchoc/hud/HUDCounter;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCounter;->setVisible(Z)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDPaperDoll;->mAmmoCounter:Lcom/dchoc/hud/HUDCounter;

    invoke-virtual {p0, v0}, Lcom/dchoc/hud/HUDPaperDoll;->addObject(Lcom/dchoc/hud/HUDObject;)V

    return-void
.end method

.method private drawPaperDoll()V
    .locals 6

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    move-result v2

    iget-object v0, p0, Lcom/dchoc/hud/HUDPaperDoll;->mImageBackground:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDImage;->draw()V

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getActiveAvatar()Lcom/dchoc/idead/player/AvatarDescription;

    move-result-object v3

    const/4 v1, 0x0

    const/4 v0, 0x1

    invoke-virtual {v3}, Lcom/dchoc/idead/player/AvatarDescription;->getGender()I

    move-result v4

    sparse-switch v4, :sswitch_data_0

    :goto_0
    invoke-virtual {p0}, Lcom/dchoc/hud/HUDPaperDoll;->getX()I

    move-result v4

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v5

    add-int/2addr v4, v5

    invoke-virtual {p0}, Lcom/dchoc/hud/HUDPaperDoll;->getY()I

    move-result v5

    add-int/2addr v2, v5

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v1

    add-int/2addr v1, v2

    invoke-static {v4, v1, v3, v0}, Lcom/dchoc/hud/PaperDoll;->drawPaperdoll(IILcom/dchoc/idead/player/AvatarDescription;Z)V

    return-void

    :sswitch_0
    iget-object v1, p0, Lcom/dchoc/hud/HUDPaperDoll;->mLayout:Lcom/dchoc/spriteobject/SpriteObject;

    const/4 v4, 0x6

    invoke-virtual {v1, v4}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    goto :goto_0

    :sswitch_1
    iget-object v1, p0, Lcom/dchoc/hud/HUDPaperDoll;->mLayout:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v4, 0x58

    invoke-virtual {v1, v4}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    goto :goto_0

    :sswitch_2
    const/4 v0, 0x0

    iget-object v1, p0, Lcom/dchoc/hud/HUDPaperDoll;->mLayout:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v4, 0x4d

    invoke-virtual {v1, v4}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    goto :goto_0

    :sswitch_data_0
    .sparse-switch
        0x2b -> :sswitch_2
        0x781 -> :sswitch_0
        0x782 -> :sswitch_1
    .end sparse-switch
.end method


# virtual methods
.method public callback(I)V
    .locals 0

    packed-switch p1, :pswitch_data_0

    :goto_0
    return-void

    :pswitch_0
    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->switchWeapon()V

    goto :goto_0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public draw()V
    .locals 2

    invoke-virtual {p0}, Lcom/dchoc/hud/HUDPaperDoll;->isVisible()Z

    move-result v0

    if-nez v0, :cond_0

    :goto_0
    return-void

    :cond_0
    invoke-direct {p0}, Lcom/dchoc/hud/HUDPaperDoll;->drawPaperDoll()V

    iget-object v0, p0, Lcom/dchoc/hud/HUDPaperDoll;->mImageBackground:Lcom/dchoc/hud/HUDImage;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDImage;->setVisible(Z)V

    invoke-super {p0}, Lcom/dchoc/hud/HUDCollection;->draw()V

    iget-object v0, p0, Lcom/dchoc/hud/HUDPaperDoll;->mImageBackground:Lcom/dchoc/hud/HUDImage;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDImage;->setVisible(Z)V

    goto :goto_0
.end method

.method public logicUpdate(I)V
    .locals 2

    invoke-super {p0, p1}, Lcom/dchoc/hud/HUDCollection;->logicUpdate(I)V

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getCurrentWeapon()Lcom/dchoc/idead/player/InventoryItem;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/dchoc/hud/HUDPaperDoll;->mAmmoCounter:Lcom/dchoc/hud/HUDCounter;

    invoke-virtual {v0}, Lcom/dchoc/idead/player/InventoryItem;->isUsingAmmo()Z

    move-result v0

    invoke-virtual {v1, v0}, Lcom/dchoc/hud/HUDCounter;->setVisible(Z)V

    :cond_0
    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getActiveAvatar()Lcom/dchoc/idead/player/AvatarDescription;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/player/AvatarDescription;->getGender()I

    move-result v0

    sparse-switch v0, :sswitch_data_0

    :goto_0
    return-void

    :sswitch_0
    iget-object v0, p0, Lcom/dchoc/hud/HUDPaperDoll;->mButtonSwitch:Lcom/dchoc/hud/HUDButton;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDButton;->setVisible(Z)V

    goto :goto_0

    :sswitch_1
    iget-object v0, p0, Lcom/dchoc/hud/HUDPaperDoll;->mButtonSwitch:Lcom/dchoc/hud/HUDButton;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDButton;->setVisible(Z)V

    goto :goto_0

    :sswitch_data_0
    .sparse-switch
        0x2b -> :sswitch_1
        0x781 -> :sswitch_0
        0x782 -> :sswitch_0
    .end sparse-switch
.end method

.method public pointerEvent(Lcom/dchoc/idead/touch/TouchEvent;)V
    .locals 1

    invoke-super {p0, p1}, Lcom/dchoc/hud/HUDCollection;->pointerEvent(Lcom/dchoc/idead/touch/TouchEvent;)V

    invoke-virtual {p1}, Lcom/dchoc/idead/touch/TouchEvent;->isConsumed()Z

    move-result v0

    if-eqz v0, :cond_0

    :goto_0
    return-void

    :cond_0
    invoke-virtual {p0, p1}, Lcom/dchoc/hud/HUDPaperDoll;->pointerEventProfile(Lcom/dchoc/idead/touch/TouchEvent;)V

    goto :goto_0
.end method

.method public pointerEventProfile(Lcom/dchoc/idead/touch/TouchEvent;)V
    .locals 7

    const/4 v1, 0x1

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    move-result v3

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getActiveAvatar()Lcom/dchoc/idead/player/AvatarDescription;

    move-result-object v4

    invoke-virtual {v4}, Lcom/dchoc/idead/player/AvatarDescription;->getGender()I

    move-result v0

    const/16 v2, 0x2b

    if-ne v0, v2, :cond_2

    iget-object v0, p0, Lcom/dchoc/hud/HUDPaperDoll;->mLayout:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v2, 0x4d

    invoke-virtual {v0, v2}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    const/4 v0, 0x0

    :goto_0
    invoke-static {v4}, Lcom/dchoc/hud/PaperDoll;->setAvatar(Lcom/dchoc/idead/player/AvatarDescription;)V

    invoke-virtual {p1}, Lcom/dchoc/idead/touch/TouchEvent;->getX()I

    move-result v4

    invoke-virtual {p0}, Lcom/dchoc/hud/HUDPaperDoll;->getX()I

    move-result v5

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v6

    add-int/2addr v5, v6

    sub-int/2addr v4, v5

    int-to-float v4, v4

    invoke-virtual {p1}, Lcom/dchoc/idead/touch/TouchEvent;->getY()I

    move-result v5

    invoke-virtual {p0}, Lcom/dchoc/hud/HUDPaperDoll;->getY()I

    move-result v6

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v2

    add-int/2addr v2, v6

    add-int/2addr v2, v3

    sub-int v2, v5, v2

    int-to-float v2, v2

    invoke-static {v0}, Lcom/dchoc/hud/PaperDoll;->getCollisionPolygon(Z)[F

    move-result-object v0

    invoke-static {v4, v2, v0}, Lcom/dchoc/idead/isometric/IsometricUtils;->isInside(FF[F)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p1}, Lcom/dchoc/idead/touch/TouchEvent;->getType()I

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Lcom/dchoc/idead/touch/TouchEvent;->getType()I

    move-result v0

    const/4 v2, 0x2

    if-ne v0, v2, :cond_4

    :cond_0
    invoke-virtual {p1, v1}, Lcom/dchoc/idead/touch/TouchEvent;->setConsumed(Z)V

    :cond_1
    :goto_1
    return-void

    :cond_2
    invoke-virtual {v4}, Lcom/dchoc/idead/player/AvatarDescription;->getGender()I

    move-result v0

    const/16 v2, 0x782

    if-ne v0, v2, :cond_3

    iget-object v0, p0, Lcom/dchoc/hud/HUDPaperDoll;->mLayout:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v2, 0x58

    invoke-virtual {v0, v2}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    move-object v2, v0

    move v0, v1

    goto :goto_0

    :cond_3
    iget-object v0, p0, Lcom/dchoc/hud/HUDPaperDoll;->mLayout:Lcom/dchoc/spriteobject/SpriteObject;

    const/4 v2, 0x6

    invoke-virtual {v0, v2}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    move-object v2, v0

    move v0, v1

    goto :goto_0

    :cond_4
    invoke-virtual {p1}, Lcom/dchoc/idead/touch/TouchEvent;->getType()I

    move-result v0

    const/4 v2, 0x3

    if-ne v0, v2, :cond_1

    invoke-static {}, Lcom/dchoc/idead/GameEngine;->getInstance()Lcom/dchoc/idead/GameEngine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/GameEngine;->getScene()Lcom/dchoc/idead/isometric/IsometricScene;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricScene;->getPlayer()Lcom/dchoc/idead/characters/PlayerCharacter;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/dchoc/idead/isometric/IsometricScene;->centerToObject(Lcom/dchoc/idead/isometric/IsometricObject;)V

    invoke-virtual {p1, v1}, Lcom/dchoc/idead/touch/TouchEvent;->setConsumed(Z)V

    const/16 v0, 0x9

    invoke-static {v0}, Lcom/dchoc/hud/WindowManager;->isNPCDialogOpen(I)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0x13

    invoke-static {v0}, Lcom/dchoc/hud/WindowManager;->getWindow(I)Lcom/dchoc/windows/Window;

    move-result-object v0

    check-cast v0, Lcom/dchoc/windows/WindowNpcDialog;

    invoke-virtual {v0}, Lcom/dchoc/windows/WindowNpcDialog;->closeTooltip()V

    invoke-static {}, Lcom/dchoc/hud/WindowManager;->closeWindow()V

    goto :goto_1
.end method
