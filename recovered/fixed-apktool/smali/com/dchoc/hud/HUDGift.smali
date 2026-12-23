.class public Lcom/dchoc/hud/HUDGift;
.super Lcom/dchoc/hud/HUDObject;


# static fields
.field public static final BUTTON_SEND:I = 0x0

.field public static final COLLISION_BACKGROUND:I = 0x0

.field public static final COLLISION_ICON:I = 0x2

.field public static final COLLISION_SEND:I = 0x1


# instance fields
.field private mButtonSend:Lcom/dchoc/hud/HUDButton;

.field private mCollection:Lcom/dchoc/hud/HUDCollection;

.field private mGift:Lcom/dchoc/idead/player/NeighborGift;

.field private mImageIcon:Lcom/dchoc/hud/HUDImage;

.field protected mLayout:Lcom/dchoc/spriteobject/SpriteObject;

.field private mLocked:Z

.field private mSlotBackground:Lcom/dchoc/hud/SlotBackground;


# direct methods
.method public constructor <init>(II)V
    .locals 5

    const/4 v4, 0x0

    const/4 v0, -0x1

    invoke-direct {p0, v0}, Lcom/dchoc/hud/HUDObject;-><init>(B)V

    invoke-virtual {p0, p1, p2}, Lcom/dchoc/hud/HUDGift;->setPosition(II)V

    const v0, 0x13a37

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/hud/HUDGift;->mLayout:Lcom/dchoc/spriteobject/SpriteObject;

    iget-object v0, p0, Lcom/dchoc/hud/HUDGift;->mLayout:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, v4}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    new-instance v0, Lcom/dchoc/hud/HUDCollection;

    invoke-direct {v0}, Lcom/dchoc/hud/HUDCollection;-><init>()V

    iput-object v0, p0, Lcom/dchoc/hud/HUDGift;->mCollection:Lcom/dchoc/hud/HUDCollection;

    iget-object v0, p0, Lcom/dchoc/hud/HUDGift;->mCollection:Lcom/dchoc/hud/HUDCollection;

    invoke-virtual {v0, p0}, Lcom/dchoc/hud/HUDCollection;->setParent(Lcom/dchoc/hud/HUDObject;)V

    new-instance v0, Lcom/dchoc/hud/SlotBackground;

    iget-object v1, p0, Lcom/dchoc/hud/HUDGift;->mLayout:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v1, v4}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/dchoc/hud/SlotBackground;-><init>(Lcom/dchoc/spriteobject/CollisionBox;)V

    iput-object v0, p0, Lcom/dchoc/hud/HUDGift;->mSlotBackground:Lcom/dchoc/hud/SlotBackground;

    iget-object v0, p0, Lcom/dchoc/hud/HUDGift;->mCollection:Lcom/dchoc/hud/HUDCollection;

    iget-object v1, p0, Lcom/dchoc/hud/HUDGift;->mSlotBackground:Lcom/dchoc/hud/SlotBackground;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDGift;->mLayout:Lcom/dchoc/spriteobject/SpriteObject;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    new-instance v1, Lcom/dchoc/hud/HUDImage;

    const/4 v2, 0x0

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v3

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v0

    invoke-direct {v1, v2, v3, v0, v4}, Lcom/dchoc/hud/HUDImage;-><init>(Lcom/dchoc/spriteobject/SpriteObject;IIZ)V

    iput-object v1, p0, Lcom/dchoc/hud/HUDGift;->mImageIcon:Lcom/dchoc/hud/HUDImage;

    iget-object v0, p0, Lcom/dchoc/hud/HUDGift;->mCollection:Lcom/dchoc/hud/HUDCollection;

    iget-object v1, p0, Lcom/dchoc/hud/HUDGift;->mImageIcon:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDGift;->mLayout:Lcom/dchoc/spriteobject/SpriteObject;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    new-instance v1, Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v2

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v0

    const v3, 0x10532

    invoke-direct {v1, v4, v2, v0, v3}, Lcom/dchoc/hud/HUDButton;-><init>(IIII)V

    iput-object v1, p0, Lcom/dchoc/hud/HUDGift;->mButtonSend:Lcom/dchoc/hud/HUDButton;

    iget-object v0, p0, Lcom/dchoc/hud/HUDGift;->mButtonSend:Lcom/dchoc/hud/HUDButton;

    const/16 v1, 0x627

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDButton;->setText(I)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDGift;->mCollection:Lcom/dchoc/hud/HUDCollection;

    iget-object v1, p0, Lcom/dchoc/hud/HUDGift;->mButtonSend:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iput-boolean v4, p0, Lcom/dchoc/hud/HUDGift;->mLocked:Z

    return-void
.end method

.method private isSendButtonEnabled()Z
    .locals 2

    iget-object v0, p0, Lcom/dchoc/hud/HUDGift;->mGift:Lcom/dchoc/idead/player/NeighborGift;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/hud/HUDGift;->mGift:Lcom/dchoc/idead/player/NeighborGift;

    invoke-virtual {v0}, Lcom/dchoc/idead/player/NeighborGift;->getNeighbor()Lcom/dchoc/idead/player/NeighborProfile;

    move-result-object v0

    :goto_0
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/dchoc/idead/player/NeighborProfile;->getType()I

    move-result v0

    const/16 v1, 0x786

    if-ne v0, v1, :cond_1

    iget-boolean v0, p0, Lcom/dchoc/hud/HUDGift;->mLocked:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/dchoc/hud/HUDGift;->mGift:Lcom/dchoc/idead/player/NeighborGift;

    invoke-virtual {v0}, Lcom/dchoc/idead/player/NeighborGift;->isSent()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/dchoc/hud/HUDGift;->mGift:Lcom/dchoc/idead/player/NeighborGift;

    invoke-virtual {v0}, Lcom/dchoc/idead/player/NeighborGift;->canSend()Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    :goto_1
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    goto :goto_1
.end method


# virtual methods
.method public callback(I)V
    .locals 3

    if-nez p1, :cond_1

    iget-object v0, p0, Lcom/dchoc/hud/HUDGift;->mGift:Lcom/dchoc/idead/player/NeighborGift;

    invoke-virtual {v0}, Lcom/dchoc/idead/player/NeighborGift;->getNeighbor()Lcom/dchoc/idead/player/NeighborProfile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/player/NeighborProfile;->isWifiFriend()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "Gift"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "HUDGift$callBack BUTTON_SEND "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/dchoc/hud/HUDGift;->mGift:Lcom/dchoc/idead/player/NeighborGift;

    invoke-virtual {v2}, Lcom/dchoc/idead/player/NeighborGift;->getNeighbor()Lcom/dchoc/idead/player/NeighborProfile;

    move-result-object v2

    invoke-virtual {v2}, Lcom/dchoc/idead/player/NeighborProfile;->getUserID()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " mGift.getGiftItem().getID() "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/dchoc/hud/HUDGift;->mGift:Lcom/dchoc/idead/player/NeighborGift;

    invoke-virtual {v2}, Lcom/dchoc/idead/player/NeighborGift;->getGiftItem()Lcom/dchoc/idead/items/GiftItem;

    move-result-object v2

    invoke-virtual {v2}, Lcom/dchoc/idead/items/GiftItem;->getID()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {}, Lcom/dchoc/AlljoynBridge;->getInstance()Lcom/dchoc/AlljoynBridge;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/dchoc/DCiDead;->getUsername()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getProfile()Lcom/dchoc/idead/player/Profile;

    move-result-object v2

    invoke-virtual {v2}, Lcom/dchoc/idead/player/Profile;->getUserID()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/dchoc/hud/HUDGift;->mGift:Lcom/dchoc/idead/player/NeighborGift;

    invoke-virtual {v2}, Lcom/dchoc/idead/player/NeighborGift;->getNeighbor()Lcom/dchoc/idead/player/NeighborProfile;

    move-result-object v2

    invoke-virtual {v2}, Lcom/dchoc/idead/player/NeighborProfile;->getUserID()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "gift"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/dchoc/hud/HUDGift;->mGift:Lcom/dchoc/idead/player/NeighborGift;

    invoke-virtual {v2}, Lcom/dchoc/idead/player/NeighborGift;->getGiftItem()Lcom/dchoc/idead/items/GiftItem;

    move-result-object v2

    invoke-virtual {v2}, Lcom/dchoc/idead/items/GiftItem;->getID()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/dchoc/AlljoynBridge;->hostSetChannelName(Ljava/lang/String;)V

    invoke-static {}, Lcom/dchoc/AlljoynBridge;->getInstance()Lcom/dchoc/AlljoynBridge;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/AlljoynBridge;->hostAdvertiseChannel()V

    :cond_0
    iget-object v0, p0, Lcom/dchoc/hud/HUDGift;->mGift:Lcom/dchoc/idead/player/NeighborGift;

    invoke-virtual {v0}, Lcom/dchoc/idead/player/NeighborGift;->send()V

    iget-object v0, p0, Lcom/dchoc/hud/HUDGift;->mGift:Lcom/dchoc/idead/player/NeighborGift;

    invoke-virtual {v0}, Lcom/dchoc/idead/player/NeighborGift;->getNeighbor()Lcom/dchoc/idead/player/NeighborProfile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/player/NeighborProfile;->isWifiFriend()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {}, Lcom/dchoc/AlljoynBridge;->getInstance()Lcom/dchoc/AlljoynBridge;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/AlljoynBridge;->killConnection()V

    :cond_1
    return-void
.end method

.method public draw()V
    .locals 1

    invoke-virtual {p0}, Lcom/dchoc/hud/HUDGift;->isVisible()Z

    move-result v0

    if-nez v0, :cond_0

    :goto_0
    return-void

    :cond_0
    iget-object v0, p0, Lcom/dchoc/hud/HUDGift;->mCollection:Lcom/dchoc/hud/HUDCollection;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDCollection;->draw()V

    goto :goto_0
.end method

.method public getGift()Lcom/dchoc/idead/player/NeighborGift;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/hud/HUDGift;->mGift:Lcom/dchoc/idead/player/NeighborGift;

    return-object v0
.end method

.method public logicUpdate(I)V
    .locals 2

    iget-object v0, p0, Lcom/dchoc/hud/HUDGift;->mCollection:Lcom/dchoc/hud/HUDCollection;

    invoke-virtual {v0, p1}, Lcom/dchoc/hud/HUDCollection;->logicUpdate(I)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDGift;->mGift:Lcom/dchoc/idead/player/NeighborGift;

    if-nez v0, :cond_0

    :goto_0
    return-void

    :cond_0
    invoke-direct {p0}, Lcom/dchoc/hud/HUDGift;->isSendButtonEnabled()Z

    move-result v0

    iget-object v1, p0, Lcom/dchoc/hud/HUDGift;->mButtonSend:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v1, v0}, Lcom/dchoc/hud/HUDButton;->setEnabled(Z)V

    iget-object v1, p0, Lcom/dchoc/hud/HUDGift;->mImageIcon:Lcom/dchoc/hud/HUDImage;

    if-nez v0, :cond_1

    const/4 v0, 0x1

    :goto_1
    invoke-virtual {v1, v0}, Lcom/dchoc/hud/HUDImage;->setSemitransparent(Z)V

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    goto :goto_1
.end method

.method public pointerEvent(Lcom/dchoc/idead/touch/TouchEvent;)V
    .locals 1

    iget-object v0, p0, Lcom/dchoc/hud/HUDGift;->mCollection:Lcom/dchoc/hud/HUDCollection;

    invoke-virtual {v0, p1}, Lcom/dchoc/hud/HUDCollection;->pointerEvent(Lcom/dchoc/idead/touch/TouchEvent;)V

    return-void
.end method

.method public setGift(Lcom/dchoc/idead/player/NeighborGift;)V
    .locals 3

    if-nez p1, :cond_0

    :goto_0
    return-void

    :cond_0
    iput-object p1, p0, Lcom/dchoc/hud/HUDGift;->mGift:Lcom/dchoc/idead/player/NeighborGift;

    invoke-virtual {p1}, Lcom/dchoc/idead/player/NeighborGift;->getGiftItem()Lcom/dchoc/idead/items/GiftItem;

    move-result-object v0

    iget-object v1, p0, Lcom/dchoc/hud/HUDGift;->mImageIcon:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/GiftItem;->getIconAnimation()Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/dchoc/hud/HUDImage;->setImage(Lcom/dchoc/spriteobject/SpriteObject;)V

    invoke-virtual {v0}, Lcom/dchoc/idead/items/GiftItem;->isLockedByLevel()Z

    move-result v1

    if-nez v1, :cond_1

    invoke-virtual {v0}, Lcom/dchoc/idead/items/GiftItem;->isLockedByMission()Z

    move-result v0

    if-eqz v0, :cond_2

    :cond_1
    const/4 v0, 0x1

    :goto_1
    iput-boolean v0, p0, Lcom/dchoc/hud/HUDGift;->mLocked:Z

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    goto :goto_1
.end method
