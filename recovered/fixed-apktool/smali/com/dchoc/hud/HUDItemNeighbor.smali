.class public Lcom/dchoc/hud/HUDItemNeighbor;
.super Lcom/dchoc/hud/HUDItem;


# static fields
.field public static final BUTTON_HIRE:I = 0x1

.field public static final BUTTON_VISIT:I = 0x0

.field public static final COLLISION_BACKGROUND:I = 0x0

.field public static final COLLISION_DOG:I = 0xb

.field public static final COLLISION_GIFT:I = 0x5

.field public static final COLLISION_HIRE:I = 0x2

.field public static final COLLISION_LEVEL:I = 0x3

.field public static final COLLISION_MAIN:I = 0x9

.field public static final COLLISION_PORTRAIT:I = 0xd

.field public static final COLLISION_SIZE:I = 0xc

.field public static final COLLISION_SPOUSE:I = 0xa

.field public static final COLLISION_TITLE:I = 0x4

.field public static final COLLISION_VISIT:I = 0x1

.field public static final GIFTS_MAX:I = 0x4


# instance fields
.field private alljoynSprite:Lcom/dchoc/spriteobject/SpriteObject;

.field public mButtonHire:Lcom/dchoc/hud/HUDButton;

.field private mButtonVisit:Lcom/dchoc/hud/HUDButton;

.field private mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

.field private mGifts:[Lcom/dchoc/hud/HUDGift;

.field private mImagePortrait:Lcom/dchoc/hud/HUDImage;

.field private mImagePortraitX:I

.field private mImagePortraitY:I

.field private mImageStar:Lcom/dchoc/hud/HUDImage;

.field private mIntegerLevel:Lcom/dchoc/hud/HUDInteger;

.field private mNeighbor:Lcom/dchoc/idead/player/NeighborProfile;

.field private mSlotBackground:Lcom/dchoc/hud/SlotBackground;

.field private mTextTitle:Lcom/dchoc/hud/HUDAutoTextField;


# direct methods
.method public constructor <init>()V
    .locals 10

    const/4 v9, 0x2

    const/4 v8, 0x4

    const/4 v7, 0x3

    const/4 v6, 0x1

    const/4 v1, 0x0

    invoke-direct {p0}, Lcom/dchoc/hud/HUDItem;-><init>()V

    const v0, 0x13a3f

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/hud/HUDItemNeighbor;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemNeighbor;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v2, 0xc

    invoke-virtual {v0, v2}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v2

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v0

    invoke-virtual {p0, v2, v0}, Lcom/dchoc/hud/HUDItemNeighbor;->setSize(II)V

    new-instance v0, Lcom/dchoc/hud/SlotBackground;

    iget-object v2, p0, Lcom/dchoc/hud/HUDItemNeighbor;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v2, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    invoke-direct {v0, v2}, Lcom/dchoc/hud/SlotBackground;-><init>(Lcom/dchoc/spriteobject/CollisionBox;)V

    iput-object v0, p0, Lcom/dchoc/hud/HUDItemNeighbor;->mSlotBackground:Lcom/dchoc/hud/SlotBackground;

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemNeighbor;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v2, 0xd

    invoke-virtual {v0, v2}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v2

    iput v2, p0, Lcom/dchoc/hud/HUDItemNeighbor;->mImagePortraitX:I

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v2

    iput v2, p0, Lcom/dchoc/hud/HUDItemNeighbor;->mImagePortraitY:I

    new-instance v2, Lcom/dchoc/hud/HUDImage;

    const/4 v3, 0x0

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v4

    add-int/lit8 v4, v4, 0x64

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v0

    add-int/lit16 v0, v0, 0x8c

    invoke-direct {v2, v3, v4, v0, v1}, Lcom/dchoc/hud/HUDImage;-><init>(Lcom/dchoc/spriteobject/SpriteObject;IIZ)V

    iput-object v2, p0, Lcom/dchoc/hud/HUDItemNeighbor;->mImagePortrait:Lcom/dchoc/hud/HUDImage;

    new-instance v0, Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v2, p0, Lcom/dchoc/hud/HUDItemNeighbor;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v2, v8}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    invoke-direct {v0, v2}, Lcom/dchoc/hud/HUDAutoTextField;-><init>(Lcom/dchoc/spriteobject/CollisionBox;)V

    iput-object v0, p0, Lcom/dchoc/hud/HUDItemNeighbor;->mTextTitle:Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemNeighbor;->mTextTitle:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v6, v6}, Lcom/dchoc/hud/HUDAutoTextField;->setCentered(ZZ)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemNeighbor;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, v6}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    new-instance v2, Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v3

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v0

    const v4, 0x10491

    invoke-direct {v2, v1, v3, v0, v4}, Lcom/dchoc/hud/HUDButton;-><init>(IIII)V

    iput-object v2, p0, Lcom/dchoc/hud/HUDItemNeighbor;->mButtonVisit:Lcom/dchoc/hud/HUDButton;

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemNeighbor;->mButtonVisit:Lcom/dchoc/hud/HUDButton;

    const/16 v2, 0x626

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDButton;->setText(I)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemNeighbor;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, v9}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    new-instance v2, Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v3

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v0

    const v4, 0x10491

    invoke-direct {v2, v6, v3, v0, v4}, Lcom/dchoc/hud/HUDButton;-><init>(IIII)V

    iput-object v2, p0, Lcom/dchoc/hud/HUDItemNeighbor;->mButtonHire:Lcom/dchoc/hud/HUDButton;

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemNeighbor;->mButtonHire:Lcom/dchoc/hud/HUDButton;

    const/16 v2, 0x1fe

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDButton;->setText(I)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemNeighbor;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, v7}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    new-instance v2, Lcom/dchoc/hud/HUDImage;

    const v3, 0x13aec

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v4

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v0

    invoke-direct {v2, v3, v4, v0}, Lcom/dchoc/hud/HUDImage;-><init>(III)V

    iput-object v2, p0, Lcom/dchoc/hud/HUDItemNeighbor;->mImageStar:Lcom/dchoc/hud/HUDImage;

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemNeighbor;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, v7}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    new-instance v2, Lcom/dchoc/hud/HUDInteger;

    const v3, 0x10964

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v4

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v0

    invoke-direct {v2, v3, v4, v0}, Lcom/dchoc/hud/HUDInteger;-><init>(III)V

    iput-object v2, p0, Lcom/dchoc/hud/HUDItemNeighbor;->mIntegerLevel:Lcom/dchoc/hud/HUDInteger;

    new-array v0, v8, [Lcom/dchoc/hud/HUDGift;

    iput-object v0, p0, Lcom/dchoc/hud/HUDItemNeighbor;->mGifts:[Lcom/dchoc/hud/HUDGift;

    move v0, v1

    :goto_0
    if-ge v0, v8, :cond_0

    iget-object v2, p0, Lcom/dchoc/hud/HUDItemNeighbor;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    add-int/lit8 v3, v0, 0x5

    invoke-virtual {v2, v3}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    iget-object v3, p0, Lcom/dchoc/hud/HUDItemNeighbor;->mGifts:[Lcom/dchoc/hud/HUDGift;

    new-instance v4, Lcom/dchoc/hud/HUDGift;

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v5

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v2

    invoke-direct {v4, v5, v2}, Lcom/dchoc/hud/HUDGift;-><init>(II)V

    aput-object v4, v3, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    const/16 v0, 0xb

    new-array v0, v0, [Lcom/dchoc/hud/HUDObject;

    iget-object v2, p0, Lcom/dchoc/hud/HUDItemNeighbor;->mSlotBackground:Lcom/dchoc/hud/SlotBackground;

    aput-object v2, v0, v1

    iget-object v2, p0, Lcom/dchoc/hud/HUDItemNeighbor;->mImagePortrait:Lcom/dchoc/hud/HUDImage;

    aput-object v2, v0, v6

    iget-object v2, p0, Lcom/dchoc/hud/HUDItemNeighbor;->mTextTitle:Lcom/dchoc/hud/HUDAutoTextField;

    aput-object v2, v0, v9

    iget-object v2, p0, Lcom/dchoc/hud/HUDItemNeighbor;->mButtonVisit:Lcom/dchoc/hud/HUDButton;

    aput-object v2, v0, v7

    iget-object v2, p0, Lcom/dchoc/hud/HUDItemNeighbor;->mButtonHire:Lcom/dchoc/hud/HUDButton;

    aput-object v2, v0, v8

    const/4 v2, 0x5

    iget-object v3, p0, Lcom/dchoc/hud/HUDItemNeighbor;->mImageStar:Lcom/dchoc/hud/HUDImage;

    aput-object v3, v0, v2

    const/4 v2, 0x6

    iget-object v3, p0, Lcom/dchoc/hud/HUDItemNeighbor;->mIntegerLevel:Lcom/dchoc/hud/HUDInteger;

    aput-object v3, v0, v2

    const/4 v2, 0x7

    iget-object v3, p0, Lcom/dchoc/hud/HUDItemNeighbor;->mGifts:[Lcom/dchoc/hud/HUDGift;

    aget-object v1, v3, v1

    aput-object v1, v0, v2

    const/16 v1, 0x8

    iget-object v2, p0, Lcom/dchoc/hud/HUDItemNeighbor;->mGifts:[Lcom/dchoc/hud/HUDGift;

    aget-object v2, v2, v6

    aput-object v2, v0, v1

    const/16 v1, 0x9

    iget-object v2, p0, Lcom/dchoc/hud/HUDItemNeighbor;->mGifts:[Lcom/dchoc/hud/HUDGift;

    aget-object v2, v2, v9

    aput-object v2, v0, v1

    const/16 v1, 0xa

    iget-object v2, p0, Lcom/dchoc/hud/HUDItemNeighbor;->mGifts:[Lcom/dchoc/hud/HUDGift;

    aget-object v2, v2, v7

    aput-object v2, v0, v1

    iput-object v0, p0, Lcom/dchoc/hud/HUDItemNeighbor;->mObjects:[Lcom/dchoc/hud/HUDObject;

    invoke-virtual {p0}, Lcom/dchoc/hud/HUDItemNeighbor;->initObjects()V

    return-void
.end method

.method private canHire()Z
    .locals 3

    const/4 v0, 0x0

    invoke-static {}, Lcom/dchoc/idead/GameEngineUtils;->isAtNeigborsPlace()Z

    move-result v1

    if-eqz v1, :cond_1

    :cond_0
    :goto_0
    return v0

    :cond_1
    iget-object v1, p0, Lcom/dchoc/hud/HUDItemNeighbor;->mNeighbor:Lcom/dchoc/idead/player/NeighborProfile;

    invoke-virtual {v1}, Lcom/dchoc/idead/player/NeighborProfile;->getType()I

    move-result v1

    const/16 v2, 0x9d2

    if-eq v1, v2, :cond_0

    iget-object v1, p0, Lcom/dchoc/hud/HUDItemNeighbor;->mNeighbor:Lcom/dchoc/idead/player/NeighborProfile;

    invoke-virtual {v1}, Lcom/dchoc/idead/player/NeighborProfile;->isHired()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getHiresLeft()I

    move-result v1

    if-lez v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0
.end method

.method private updateHire(I)V
    .locals 4

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemNeighbor;->mNeighbor:Lcom/dchoc/idead/player/NeighborProfile;

    invoke-virtual {v0}, Lcom/dchoc/idead/player/NeighborProfile;->isHired()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getHireCountdownLeft()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-gez v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemNeighbor;->mNeighbor:Lcom/dchoc/idead/player/NeighborProfile;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/dchoc/idead/player/NeighborProfile;->setHired(Z)V

    :cond_0
    iget-object v0, p0, Lcom/dchoc/hud/HUDItemNeighbor;->mButtonHire:Lcom/dchoc/hud/HUDButton;

    invoke-direct {p0}, Lcom/dchoc/hud/HUDItemNeighbor;->canHire()Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDButton;->setEnabled(Z)V

    return-void
.end method


# virtual methods
.method public callback(I)V
    .locals 2

    if-nez p1, :cond_1

    invoke-static {}, Lcom/dchoc/hud/WindowManager;->closeWindow()V

    invoke-static {}, Lcom/dchoc/idead/GameEngine;->getInstance()Lcom/dchoc/idead/GameEngine;

    move-result-object v0

    iget-object v1, p0, Lcom/dchoc/hud/HUDItemNeighbor;->mNeighbor:Lcom/dchoc/idead/player/NeighborProfile;

    invoke-virtual {v0, v1}, Lcom/dchoc/idead/GameEngine;->visitNeighbor(Lcom/dchoc/idead/player/NeighborProfile;)V

    :cond_0
    :goto_0
    return-void

    :cond_1
    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    invoke-static {}, Lcom/dchoc/hud/WindowManager;->closeWindow()V

    invoke-static {}, Lcom/dchoc/idead/GameEngine;->getInstance()Lcom/dchoc/idead/GameEngine;

    move-result-object v0

    iget-object v1, p0, Lcom/dchoc/hud/HUDItemNeighbor;->mNeighbor:Lcom/dchoc/idead/player/NeighborProfile;

    invoke-virtual {v0, v1}, Lcom/dchoc/idead/GameEngine;->setNeighbor(Lcom/dchoc/idead/player/NeighborProfile;)V

    const/4 v0, 0x7

    invoke-static {v0}, Lcom/dchoc/hud/HUD;->changeState(I)V

    goto :goto_0
.end method

.method public draw()V
    .locals 11

    const/4 v10, 0x1

    invoke-super {p0}, Lcom/dchoc/hud/HUDItem;->draw()V

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemNeighbor;->mNeighbor:Lcom/dchoc/idead/player/NeighborProfile;

    if-nez v0, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    iget-object v0, p0, Lcom/dchoc/hud/HUDItemNeighbor;->mNeighbor:Lcom/dchoc/idead/player/NeighborProfile;

    invoke-virtual {v0}, Lcom/dchoc/idead/player/NeighborProfile;->isWifiFriend()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/dchoc/hud/HUDItemNeighbor;->getX()I

    move-result v0

    invoke-virtual {p0}, Lcom/dchoc/hud/HUDItemNeighbor;->getY()I

    move-result v1

    iget-object v2, p0, Lcom/dchoc/hud/HUDItemNeighbor;->mNeighbor:Lcom/dchoc/idead/player/NeighborProfile;

    invoke-virtual {v2}, Lcom/dchoc/idead/player/NeighborProfile;->getAvatars()Ljava/util/Vector;

    move-result-object v2

    iget-object v3, p0, Lcom/dchoc/hud/HUDItemNeighbor;->mNeighbor:Lcom/dchoc/idead/player/NeighborProfile;

    const/16 v4, 0xf

    invoke-virtual {v3, v4}, Lcom/dchoc/idead/player/NeighborProfile;->getAvatar(I)Lcom/dchoc/idead/player/AvatarDescription;

    move-result-object v3

    iget-object v4, p0, Lcom/dchoc/hud/HUDItemNeighbor;->mNeighbor:Lcom/dchoc/idead/player/NeighborProfile;

    const/16 v5, 0x29

    invoke-virtual {v4, v5}, Lcom/dchoc/idead/player/NeighborProfile;->getAvatar(I)Lcom/dchoc/idead/player/AvatarDescription;

    move-result-object v4

    iget-object v5, p0, Lcom/dchoc/hud/HUDItemNeighbor;->mNeighbor:Lcom/dchoc/idead/player/NeighborProfile;

    const/16 v6, 0x2b

    invoke-virtual {v5, v6}, Lcom/dchoc/idead/player/NeighborProfile;->getAvatar(I)Lcom/dchoc/idead/player/AvatarDescription;

    move-result-object v5

    iget-object v6, p0, Lcom/dchoc/hud/HUDItemNeighbor;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v7, 0x9

    invoke-virtual {v6, v7}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v6

    iget-object v7, p0, Lcom/dchoc/hud/HUDItemNeighbor;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v8, 0xa

    invoke-virtual {v7, v8}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v7

    iget-object v8, p0, Lcom/dchoc/hud/HUDItemNeighbor;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v9, 0xb

    invoke-virtual {v8, v9}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v8

    invoke-virtual {v2}, Ljava/util/Vector;->size()I

    move-result v2

    packed-switch v2, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-virtual {v6}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v2

    add-int/2addr v0, v2

    invoke-virtual {v6}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v2

    add-int/2addr v1, v2

    invoke-virtual {v6}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v2

    add-int/2addr v1, v2

    invoke-static {v0, v1, v3, v10}, Lcom/dchoc/hud/PaperDoll;->drawPaperdollByLegs(IILcom/dchoc/idead/player/AvatarDescription;Z)V

    goto :goto_0

    :pswitch_1
    invoke-virtual {v6}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v2

    add-int/2addr v2, v0

    invoke-virtual {v6}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v9

    add-int/2addr v9, v1

    invoke-virtual {v6}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v6

    add-int/2addr v6, v9

    invoke-static {v2, v6, v3, v10}, Lcom/dchoc/hud/PaperDoll;->drawPaperdollByLegs(IILcom/dchoc/idead/player/AvatarDescription;Z)V

    invoke-virtual {v7}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v2

    add-int/2addr v2, v0

    invoke-virtual {v7}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v3

    add-int/2addr v3, v1

    invoke-virtual {v7}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v6

    add-int/2addr v3, v6

    invoke-static {v2, v3, v4, v10}, Lcom/dchoc/hud/PaperDoll;->drawPaperdollByLegs(IILcom/dchoc/idead/player/AvatarDescription;Z)V

    invoke-virtual {v8}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v2

    add-int/2addr v0, v2

    invoke-virtual {v8}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v2

    add-int/2addr v1, v2

    invoke-virtual {v8}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v2

    add-int/2addr v1, v2

    const/4 v2, 0x0

    invoke-static {v0, v1, v5, v2}, Lcom/dchoc/hud/PaperDoll;->drawPaperdollByLegs(IILcom/dchoc/idead/player/AvatarDescription;Z)V

    goto/16 :goto_0

    :pswitch_2
    invoke-virtual {v8}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v2

    add-int/2addr v2, v0

    invoke-virtual {v6}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v5

    invoke-virtual {v8}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v8

    sub-int/2addr v5, v8

    div-int/lit8 v5, v5, 0x2

    add-int/2addr v2, v5

    invoke-virtual {v6}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v5

    add-int/2addr v5, v1

    invoke-virtual {v6}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v8

    add-int/2addr v5, v8

    invoke-static {v2, v5, v3, v10}, Lcom/dchoc/hud/PaperDoll;->drawPaperdollByLegs(IILcom/dchoc/idead/player/AvatarDescription;Z)V

    invoke-virtual {v6}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v2

    add-int/2addr v0, v2

    invoke-virtual {v7}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v2

    invoke-virtual {v6}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v3

    sub-int/2addr v2, v3

    div-int/lit8 v2, v2, 0x2

    add-int/2addr v0, v2

    invoke-virtual {v7}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v2

    add-int/2addr v1, v2

    invoke-virtual {v7}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v2

    add-int/2addr v1, v2

    invoke-static {v0, v1, v4, v10}, Lcom/dchoc/hud/PaperDoll;->drawPaperdollByLegs(IILcom/dchoc/idead/player/AvatarDescription;Z)V

    goto/16 :goto_0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method public getNeighbor()Lcom/dchoc/idead/player/NeighborProfile;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemNeighbor;->mNeighbor:Lcom/dchoc/idead/player/NeighborProfile;

    return-object v0
.end method

.method public getParameterForSort()I
    .locals 1

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemNeighbor;->mNeighbor:Lcom/dchoc/idead/player/NeighborProfile;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemNeighbor;->mNeighbor:Lcom/dchoc/idead/player/NeighborProfile;

    invoke-virtual {v0}, Lcom/dchoc/idead/player/NeighborProfile;->getLevel()I

    move-result v0

    neg-int v0, v0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public logicUpdate(I)V
    .locals 2

    invoke-virtual {p0}, Lcom/dchoc/hud/HUDItemNeighbor;->isVisible()Z

    move-result v0

    if-nez v0, :cond_0

    :goto_0
    return-void

    :cond_0
    invoke-super {p0, p1}, Lcom/dchoc/hud/HUDItem;->logicUpdate(I)V

    invoke-static {}, Lcom/dchoc/idead/GameEngine;->getInstance()Lcom/dchoc/idead/GameEngine;

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemNeighbor;->mNeighbor:Lcom/dchoc/idead/player/NeighborProfile;

    invoke-virtual {v0}, Lcom/dchoc/idead/player/NeighborProfile;->isUpdated()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemNeighbor;->mNeighbor:Lcom/dchoc/idead/player/NeighborProfile;

    invoke-virtual {p0, v0}, Lcom/dchoc/hud/HUDItemNeighbor;->setNeighbor(Lcom/dchoc/idead/player/NeighborProfile;)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemNeighbor;->mNeighbor:Lcom/dchoc/idead/player/NeighborProfile;

    invoke-virtual {v0}, Lcom/dchoc/idead/player/NeighborProfile;->resetUpdated()V

    :cond_1
    iget-object v0, p0, Lcom/dchoc/hud/HUDItemNeighbor;->mNeighbor:Lcom/dchoc/idead/player/NeighborProfile;

    invoke-virtual {v0}, Lcom/dchoc/idead/player/NeighborProfile;->getActionsLeft()I

    move-result v0

    if-lez v0, :cond_2

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemNeighbor;->mButtonVisit:Lcom/dchoc/hud/HUDButton;

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDButton;->changeStyle(I)V

    :goto_1
    invoke-direct {p0, p1}, Lcom/dchoc/hud/HUDItemNeighbor;->updateHire(I)V

    goto :goto_0

    :cond_2
    iget-object v0, p0, Lcom/dchoc/hud/HUDItemNeighbor;->mButtonVisit:Lcom/dchoc/hud/HUDButton;

    const/4 v1, 0x6

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDButton;->changeStyle(I)V

    goto :goto_1
.end method

.method public pointerEvent(Lcom/dchoc/idead/touch/TouchEvent;)V
    .locals 2

    invoke-virtual {p0}, Lcom/dchoc/hud/HUDItemNeighbor;->isVisible()Z

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    return-void

    :cond_1
    iget-object v0, p0, Lcom/dchoc/hud/HUDItemNeighbor;->mObjects:[Lcom/dchoc/hud/HUDObject;

    array-length v0, v0

    add-int/lit8 v0, v0, -0x1

    :goto_0
    if-ltz v0, :cond_0

    iget-object v1, p0, Lcom/dchoc/hud/HUDItemNeighbor;->mObjects:[Lcom/dchoc/hud/HUDObject;

    aget-object v1, v1, v0

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/dchoc/hud/HUDItemNeighbor;->mObjects:[Lcom/dchoc/hud/HUDObject;

    aget-object v1, v1, v0

    invoke-virtual {v1, p1}, Lcom/dchoc/hud/HUDObject;->pointerEvent(Lcom/dchoc/idead/touch/TouchEvent;)V

    :cond_2
    add-int/lit8 v0, v0, -0x1

    goto :goto_0
.end method

.method public setNeighbor(Lcom/dchoc/idead/player/NeighborProfile;)V
    .locals 5

    const/4 v4, 0x1

    if-nez p1, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    iput-object p1, p0, Lcom/dchoc/hud/HUDItemNeighbor;->mNeighbor:Lcom/dchoc/idead/player/NeighborProfile;

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemNeighbor;->mTextTitle:Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v1, p0, Lcom/dchoc/hud/HUDItemNeighbor;->mNeighbor:Lcom/dchoc/idead/player/NeighborProfile;

    invoke-virtual {v1}, Lcom/dchoc/idead/player/NeighborProfile;->getName()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x2

    invoke-static {v2}, Lcom/dchoc/DCiDead;->getFont(I)Lcom/dchoc/imagefont/ImageFont;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/hud/HUDAutoTextField;->setText(Ljava/lang/String;Lcom/dchoc/imagefont/ImageFont;)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemNeighbor;->mIntegerLevel:Lcom/dchoc/hud/HUDInteger;

    iget-object v1, p0, Lcom/dchoc/hud/HUDItemNeighbor;->mNeighbor:Lcom/dchoc/idead/player/NeighborProfile;

    invoke-virtual {v1}, Lcom/dchoc/idead/player/NeighborProfile;->getLevel()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDInteger;->setValue(I)V

    invoke-virtual {p1}, Lcom/dchoc/idead/player/NeighborProfile;->getGifts()Ljava/util/Vector;

    move-result-object v2

    const/4 v0, 0x0

    move v1, v0

    :goto_1
    invoke-virtual {v2}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_2

    const/4 v0, 0x4

    if-ge v1, v0, :cond_2

    invoke-virtual {v2, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/player/NeighborGift;

    iget-object v3, p0, Lcom/dchoc/hud/HUDItemNeighbor;->mGifts:[Lcom/dchoc/hud/HUDGift;

    aget-object v3, v3, v1

    invoke-virtual {v3, v0}, Lcom/dchoc/hud/HUDGift;->setGift(Lcom/dchoc/idead/player/NeighborGift;)V

    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_1

    :cond_2
    iget-object v0, p0, Lcom/dchoc/hud/HUDItemNeighbor;->mNeighbor:Lcom/dchoc/idead/player/NeighborProfile;

    invoke-virtual {v0}, Lcom/dchoc/idead/player/NeighborProfile;->isWifiFriend()Z

    move-result v0

    if-nez v0, :cond_4

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemNeighbor;->mImagePortrait:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0, v4}, Lcom/dchoc/hud/HUDImage;->setVisible(Z)V

    :cond_3
    :goto_2
    invoke-virtual {p1}, Lcom/dchoc/idead/player/NeighborProfile;->getType()I

    move-result v0

    const/16 v1, 0x9d2

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemNeighbor;->mImagePortrait:Lcom/dchoc/hud/HUDImage;

    iget v1, p0, Lcom/dchoc/hud/HUDItemNeighbor;->mImagePortraitX:I

    iget v2, p0, Lcom/dchoc/hud/HUDItemNeighbor;->mImagePortraitY:I

    add-int/lit8 v2, v2, 0x14

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/hud/HUDImage;->setPosition(II)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemNeighbor;->mImagePortrait:Lcom/dchoc/hud/HUDImage;

    const v1, 0x1056b

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDImage;->setImage(I)V

    goto :goto_0

    :cond_4
    iget-object v0, p0, Lcom/dchoc/hud/HUDItemNeighbor;->mNeighbor:Lcom/dchoc/idead/player/NeighborProfile;

    invoke-virtual {v0}, Lcom/dchoc/idead/player/NeighborProfile;->isWifiFriend()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v0

    const/16 v1, 0x400

    if-le v0, v1, :cond_6

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemNeighbor;->mImagePortrait:Lcom/dchoc/hud/HUDImage;

    iget v1, p0, Lcom/dchoc/hud/HUDItemNeighbor;->mImagePortraitX:I

    add-int/lit16 v1, v1, 0x96

    iget v2, p0, Lcom/dchoc/hud/HUDItemNeighbor;->mImagePortraitY:I

    add-int/lit16 v2, v2, 0xb4

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/hud/HUDImage;->setPosition(II)V

    :cond_5
    :goto_3
    iget-object v0, p0, Lcom/dchoc/hud/HUDItemNeighbor;->mImagePortrait:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0, v4}, Lcom/dchoc/hud/HUDImage;->setVisible(Z)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemNeighbor;->mImagePortrait:Lcom/dchoc/hud/HUDImage;

    const v1, 0x13dd9

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDImage;->setImage(I)V

    goto :goto_2

    :cond_6
    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v0

    const/16 v1, 0x1e0

    if-gt v0, v1, :cond_5

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemNeighbor;->mImagePortrait:Lcom/dchoc/hud/HUDImage;

    const v1, 0x3f19999a    # 0.6f

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDImage;->setScaleRatio(F)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemNeighbor;->mImagePortrait:Lcom/dchoc/hud/HUDImage;

    iget v1, p0, Lcom/dchoc/hud/HUDItemNeighbor;->mImagePortraitX:I

    add-int/lit8 v1, v1, 0x46

    iget v2, p0, Lcom/dchoc/hud/HUDItemNeighbor;->mImagePortraitY:I

    add-int/lit8 v2, v2, 0x64

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/hud/HUDImage;->setPosition(II)V

    goto :goto_3
.end method
