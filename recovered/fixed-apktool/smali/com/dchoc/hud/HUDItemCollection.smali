.class public final Lcom/dchoc/hud/HUDItemCollection;
.super Lcom/dchoc/hud/HUDItem;


# instance fields
.field private amounts:[I

.field private buttonBuy:[Lcom/dchoc/hud/HUDButton;

.field private buttonTrade:Lcom/dchoc/hud/HUDButton;

.field private collectibleAmounts:[Lcom/dchoc/hud/HUDInteger;

.field private collectibleIcons:[Lcom/dchoc/hud/HUDImage;

.field private mCollection:Lcom/dchoc/idead/items/Collection;

.field private mDescription:Lcom/dchoc/hud/HUDAutoTextField;

.field private mLine:Lcom/dchoc/hud/Rectangle;

.field private mRewards:[[I

.field private mSlotBackground:Lcom/dchoc/hud/SlotBackground;

.field private mTitle:Lcom/dchoc/hud/HUDAutoTextField;

.field private zombieFace:Lcom/dchoc/hud/HUDImage;


# direct methods
.method public constructor <init>(Lcom/dchoc/idead/items/Collection;)V
    .locals 11

    const/4 v10, 0x4

    const/4 v9, 0x3

    const/4 v8, 0x2

    const/4 v7, 0x1

    const/4 v1, 0x0

    invoke-direct {p0, v1}, Lcom/dchoc/hud/HUDItem;-><init>(I)V

    const v0, 0x13936

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v2

    new-instance v0, Lcom/dchoc/hud/SlotBackground;

    const/16 v3, 0xa

    invoke-virtual {v2, v3}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v3

    invoke-direct {v0, v3, p0}, Lcom/dchoc/hud/SlotBackground;-><init>(Lcom/dchoc/spriteobject/CollisionBox;Lcom/dchoc/hud/HUDObject;)V

    iput-object v0, p0, Lcom/dchoc/hud/HUDItemCollection;->mSlotBackground:Lcom/dchoc/hud/SlotBackground;

    new-instance v0, Lcom/dchoc/hud/Rectangle;

    const/16 v3, 0x22

    invoke-virtual {v2, v3}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v3

    const v4, -0x7f009fa0

    invoke-direct {v0, v3, p0, v4}, Lcom/dchoc/hud/Rectangle;-><init>(Lcom/dchoc/spriteobject/CollisionBox;Lcom/dchoc/hud/HUDObject;I)V

    iput-object v0, p0, Lcom/dchoc/hud/HUDItemCollection;->mLine:Lcom/dchoc/hud/Rectangle;

    new-instance v0, Lcom/dchoc/hud/HUDImage;

    invoke-virtual {p1}, Lcom/dchoc/idead/items/Collection;->getIconAnimationID()I

    move-result v3

    invoke-direct {v0, v3}, Lcom/dchoc/hud/HUDImage;-><init>(I)V

    iput-object v0, p0, Lcom/dchoc/hud/HUDItemCollection;->zombieFace:Lcom/dchoc/hud/HUDImage;

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemCollection;->zombieFace:Lcom/dchoc/hud/HUDImage;

    const/16 v3, 0x1e

    invoke-virtual {v2, v3}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/dchoc/hud/HUDImage;->setPosition(Lcom/dchoc/spriteobject/CollisionBox;)V

    iput-object p1, p0, Lcom/dchoc/hud/HUDItemCollection;->mCollection:Lcom/dchoc/idead/items/Collection;

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemCollection;->mCollection:Lcom/dchoc/idead/items/Collection;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/Collection;->getRewardAmount()[[I

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/hud/HUDItemCollection;->mRewards:[[I

    invoke-virtual {v2, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v0

    iput v0, p0, Lcom/dchoc/hud/HUDItemCollection;->mWidth:I

    invoke-virtual {v2, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v0

    iput v0, p0, Lcom/dchoc/hud/HUDItemCollection;->mHeight:I

    new-instance v0, Lcom/dchoc/hud/HUDButton;

    const/16 v3, 0xfa3

    const/16 v4, 0x21

    invoke-virtual {v2, v4}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v4

    invoke-direct {v0, v3, v4, v10}, Lcom/dchoc/hud/HUDButton;-><init>(ILcom/dchoc/spriteobject/CollisionBox;I)V

    iput-object v0, p0, Lcom/dchoc/hud/HUDItemCollection;->buttonTrade:Lcom/dchoc/hud/HUDButton;

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemCollection;->buttonTrade:Lcom/dchoc/hud/HUDButton;

    const/16 v3, 0x69b

    invoke-virtual {v0, v3}, Lcom/dchoc/hud/HUDButton;->setText(I)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemCollection;->buttonTrade:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v0, v7, v7}, Lcom/dchoc/hud/HUDButton;->setInheritedClipping(ZZ)V

    new-instance v0, Lcom/dchoc/hud/HUDAutoTextField;

    const/16 v3, 0x1f

    invoke-virtual {v2, v3}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v3

    invoke-direct {v0, v3}, Lcom/dchoc/hud/HUDAutoTextField;-><init>(Lcom/dchoc/spriteobject/CollisionBox;)V

    iput-object v0, p0, Lcom/dchoc/hud/HUDItemCollection;->mTitle:Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemCollection;->mTitle:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {p1}, Lcom/dchoc/idead/items/Collection;->getTitleID()I

    move-result v3

    invoke-virtual {v0, v3, v8}, Lcom/dchoc/hud/HUDAutoTextField;->setText(II)V

    new-instance v0, Lcom/dchoc/hud/HUDAutoTextField;

    const/16 v3, 0x20

    invoke-virtual {v2, v3}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v3

    invoke-direct {v0, v3}, Lcom/dchoc/hud/HUDAutoTextField;-><init>(Lcom/dchoc/spriteobject/CollisionBox;)V

    iput-object v0, p0, Lcom/dchoc/hud/HUDItemCollection;->mDescription:Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v3, p0, Lcom/dchoc/hud/HUDItemCollection;->mDescription:Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemCollection;->mRewards:[[I

    aget-object v0, v0, v1

    aget v0, v0, v1

    const/16 v4, 0x9

    if-ne v0, v4, :cond_0

    const/16 v0, 0xa5

    :goto_0
    iget-object v4, p0, Lcom/dchoc/hud/HUDItemCollection;->mRewards:[[I

    aget-object v4, v4, v1

    aget v4, v4, v7

    invoke-static {v4}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v4

    const/4 v5, -0x1

    invoke-virtual {v3, v0, v9, v4, v5}, Lcom/dchoc/hud/HUDAutoTextField;->setText(IILjava/lang/String;I)V

    invoke-virtual {p1}, Lcom/dchoc/idead/items/Collection;->getItems()[I

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [Lcom/dchoc/hud/HUDImage;

    iput-object v0, p0, Lcom/dchoc/hud/HUDItemCollection;->collectibleIcons:[Lcom/dchoc/hud/HUDImage;

    invoke-virtual {p1}, Lcom/dchoc/idead/items/Collection;->getItems()[I

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [Lcom/dchoc/hud/HUDInteger;

    iput-object v0, p0, Lcom/dchoc/hud/HUDItemCollection;->collectibleAmounts:[Lcom/dchoc/hud/HUDInteger;

    invoke-virtual {p1}, Lcom/dchoc/idead/items/Collection;->getItems()[I

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [Lcom/dchoc/hud/HUDButton;

    iput-object v0, p0, Lcom/dchoc/hud/HUDItemCollection;->buttonBuy:[Lcom/dchoc/hud/HUDButton;

    invoke-virtual {p1}, Lcom/dchoc/idead/items/Collection;->getItems()[I

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    iput-object v0, p0, Lcom/dchoc/hud/HUDItemCollection;->amounts:[I

    move v0, v1

    :goto_1
    iget-object v3, p0, Lcom/dchoc/hud/HUDItemCollection;->collectibleIcons:[Lcom/dchoc/hud/HUDImage;

    array-length v3, v3

    if-ge v0, v3, :cond_1

    iget-object v3, p0, Lcom/dchoc/hud/HUDItemCollection;->amounts:[I

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getInventory()Lcom/dchoc/idead/player/Inventory;

    move-result-object v4

    invoke-virtual {p1}, Lcom/dchoc/idead/items/Collection;->getItems()[I

    move-result-object v5

    aget v5, v5, v0

    invoke-static {v5}, Lcom/dchoc/idead/items/ItemManager;->getItem(I)Lcom/dchoc/idead/items/Item;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/dchoc/idead/player/Inventory;->getItemCount(Lcom/dchoc/idead/items/Item;)I

    move-result v4

    aput v4, v3, v0

    iget-object v3, p0, Lcom/dchoc/hud/HUDItemCollection;->collectibleIcons:[Lcom/dchoc/hud/HUDImage;

    new-instance v4, Lcom/dchoc/hud/HUDImage;

    invoke-virtual {p1}, Lcom/dchoc/idead/items/Collection;->getItems()[I

    move-result-object v5

    aget v5, v5, v0

    invoke-static {v5}, Lcom/dchoc/idead/items/ItemManager;->getItem(I)Lcom/dchoc/idead/items/Item;

    move-result-object v5

    invoke-virtual {v5}, Lcom/dchoc/idead/items/Item;->getIconAnimation()Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v5

    invoke-direct {v4, v5}, Lcom/dchoc/hud/HUDImage;-><init>(Lcom/dchoc/spriteobject/SpriteObject;)V

    aput-object v4, v3, v0

    iget-object v3, p0, Lcom/dchoc/hud/HUDItemCollection;->collectibleIcons:[Lcom/dchoc/hud/HUDImage;

    aget-object v3, v3, v0

    add-int/lit8 v4, v0, 0x32

    invoke-virtual {v2, v4}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/dchoc/hud/HUDImage;->setPosition(Lcom/dchoc/spriteobject/CollisionBox;)V

    iget-object v3, p0, Lcom/dchoc/hud/HUDItemCollection;->collectibleAmounts:[Lcom/dchoc/hud/HUDInteger;

    new-instance v4, Lcom/dchoc/hud/HUDInteger;

    const v5, 0x138ee

    invoke-direct {v4, v5}, Lcom/dchoc/hud/HUDInteger;-><init>(I)V

    aput-object v4, v3, v0

    iget-object v3, p0, Lcom/dchoc/hud/HUDItemCollection;->collectibleAmounts:[Lcom/dchoc/hud/HUDInteger;

    aget-object v3, v3, v0

    iget-object v4, p0, Lcom/dchoc/hud/HUDItemCollection;->amounts:[I

    aget v4, v4, v0

    invoke-virtual {v3, v4}, Lcom/dchoc/hud/HUDInteger;->setValue(I)V

    iget-object v3, p0, Lcom/dchoc/hud/HUDItemCollection;->collectibleAmounts:[Lcom/dchoc/hud/HUDInteger;

    aget-object v3, v3, v0

    add-int/lit8 v4, v0, 0x3c

    invoke-virtual {v2, v4}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/dchoc/hud/HUDInteger;->setPosition(Lcom/dchoc/spriteobject/CollisionBox;)V

    iget-object v3, p0, Lcom/dchoc/hud/HUDItemCollection;->buttonBuy:[Lcom/dchoc/hud/HUDButton;

    new-instance v4, Lcom/dchoc/hud/HUDButton;

    add-int/lit16 v5, v0, 0xfa9

    const v6, 0x10532

    invoke-direct {v4, v5, v1, v1, v6}, Lcom/dchoc/hud/HUDButton;-><init>(IIII)V

    aput-object v4, v3, v0

    iget-object v3, p0, Lcom/dchoc/hud/HUDItemCollection;->buttonBuy:[Lcom/dchoc/hud/HUDButton;

    aget-object v3, v3, v0

    add-int/lit8 v4, v0, 0x46

    invoke-virtual {v2, v4}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/dchoc/hud/HUDButton;->setPosition(Lcom/dchoc/spriteobject/CollisionBox;)V

    iget-object v3, p0, Lcom/dchoc/hud/HUDItemCollection;->buttonBuy:[Lcom/dchoc/hud/HUDButton;

    aget-object v3, v3, v0

    const v4, 0x104a3

    invoke-virtual {v3, v4}, Lcom/dchoc/hud/HUDButton;->setIcon(I)V

    iget-object v3, p0, Lcom/dchoc/hud/HUDItemCollection;->buttonBuy:[Lcom/dchoc/hud/HUDButton;

    aget-object v3, v3, v0

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, ""

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {p1}, Lcom/dchoc/idead/items/Collection;->getItems()[I

    move-result-object v5

    aget v5, v5, v0

    invoke-static {v5}, Lcom/dchoc/idead/items/ItemManager;->getItem(I)Lcom/dchoc/idead/items/Item;

    move-result-object v5

    invoke-virtual {v5}, Lcom/dchoc/idead/items/Item;->getPrice()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/dchoc/hud/HUDButton;->setText(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/dchoc/hud/HUDItemCollection;->buttonBuy:[Lcom/dchoc/hud/HUDButton;

    aget-object v3, v3, v0

    invoke-virtual {v3, v7, v7}, Lcom/dchoc/hud/HUDButton;->setInheritedClipping(ZZ)V

    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_1

    :cond_0
    const/16 v0, 0xa6

    goto/16 :goto_0

    :cond_1
    const/16 v0, 0x15

    new-array v0, v0, [Lcom/dchoc/hud/HUDObject;

    iget-object v2, p0, Lcom/dchoc/hud/HUDItemCollection;->mSlotBackground:Lcom/dchoc/hud/SlotBackground;

    aput-object v2, v0, v1

    iget-object v2, p0, Lcom/dchoc/hud/HUDItemCollection;->mLine:Lcom/dchoc/hud/Rectangle;

    aput-object v2, v0, v7

    iget-object v2, p0, Lcom/dchoc/hud/HUDItemCollection;->zombieFace:Lcom/dchoc/hud/HUDImage;

    aput-object v2, v0, v8

    iget-object v2, p0, Lcom/dchoc/hud/HUDItemCollection;->collectibleIcons:[Lcom/dchoc/hud/HUDImage;

    aget-object v2, v2, v1

    aput-object v2, v0, v9

    iget-object v2, p0, Lcom/dchoc/hud/HUDItemCollection;->collectibleIcons:[Lcom/dchoc/hud/HUDImage;

    aget-object v2, v2, v7

    aput-object v2, v0, v10

    const/4 v2, 0x5

    iget-object v3, p0, Lcom/dchoc/hud/HUDItemCollection;->collectibleIcons:[Lcom/dchoc/hud/HUDImage;

    aget-object v3, v3, v8

    aput-object v3, v0, v2

    const/4 v2, 0x6

    iget-object v3, p0, Lcom/dchoc/hud/HUDItemCollection;->collectibleIcons:[Lcom/dchoc/hud/HUDImage;

    aget-object v3, v3, v9

    aput-object v3, v0, v2

    const/4 v2, 0x7

    iget-object v3, p0, Lcom/dchoc/hud/HUDItemCollection;->collectibleIcons:[Lcom/dchoc/hud/HUDImage;

    aget-object v3, v3, v10

    aput-object v3, v0, v2

    const/16 v2, 0x8

    iget-object v3, p0, Lcom/dchoc/hud/HUDItemCollection;->mTitle:Lcom/dchoc/hud/HUDAutoTextField;

    aput-object v3, v0, v2

    const/16 v2, 0x9

    iget-object v3, p0, Lcom/dchoc/hud/HUDItemCollection;->mDescription:Lcom/dchoc/hud/HUDAutoTextField;

    aput-object v3, v0, v2

    const/16 v2, 0xa

    iget-object v3, p0, Lcom/dchoc/hud/HUDItemCollection;->collectibleAmounts:[Lcom/dchoc/hud/HUDInteger;

    aget-object v3, v3, v1

    aput-object v3, v0, v2

    const/16 v2, 0xb

    iget-object v3, p0, Lcom/dchoc/hud/HUDItemCollection;->collectibleAmounts:[Lcom/dchoc/hud/HUDInteger;

    aget-object v3, v3, v7

    aput-object v3, v0, v2

    const/16 v2, 0xc

    iget-object v3, p0, Lcom/dchoc/hud/HUDItemCollection;->collectibleAmounts:[Lcom/dchoc/hud/HUDInteger;

    aget-object v3, v3, v8

    aput-object v3, v0, v2

    const/16 v2, 0xd

    iget-object v3, p0, Lcom/dchoc/hud/HUDItemCollection;->collectibleAmounts:[Lcom/dchoc/hud/HUDInteger;

    aget-object v3, v3, v9

    aput-object v3, v0, v2

    const/16 v2, 0xe

    iget-object v3, p0, Lcom/dchoc/hud/HUDItemCollection;->collectibleAmounts:[Lcom/dchoc/hud/HUDInteger;

    aget-object v3, v3, v10

    aput-object v3, v0, v2

    const/16 v2, 0xf

    iget-object v3, p0, Lcom/dchoc/hud/HUDItemCollection;->buttonBuy:[Lcom/dchoc/hud/HUDButton;

    aget-object v3, v3, v1

    aput-object v3, v0, v2

    const/16 v2, 0x10

    iget-object v3, p0, Lcom/dchoc/hud/HUDItemCollection;->buttonBuy:[Lcom/dchoc/hud/HUDButton;

    aget-object v3, v3, v7

    aput-object v3, v0, v2

    const/16 v2, 0x11

    iget-object v3, p0, Lcom/dchoc/hud/HUDItemCollection;->buttonBuy:[Lcom/dchoc/hud/HUDButton;

    aget-object v3, v3, v8

    aput-object v3, v0, v2

    const/16 v2, 0x12

    iget-object v3, p0, Lcom/dchoc/hud/HUDItemCollection;->buttonBuy:[Lcom/dchoc/hud/HUDButton;

    aget-object v3, v3, v9

    aput-object v3, v0, v2

    const/16 v2, 0x13

    iget-object v3, p0, Lcom/dchoc/hud/HUDItemCollection;->buttonBuy:[Lcom/dchoc/hud/HUDButton;

    aget-object v3, v3, v10

    aput-object v3, v0, v2

    const/16 v2, 0x14

    iget-object v3, p0, Lcom/dchoc/hud/HUDItemCollection;->buttonTrade:Lcom/dchoc/hud/HUDButton;

    aput-object v3, v0, v2

    iput-object v0, p0, Lcom/dchoc/hud/HUDItemCollection;->mObjects:[Lcom/dchoc/hud/HUDObject;

    :goto_2
    iget-object v0, p0, Lcom/dchoc/hud/HUDItemCollection;->mObjects:[Lcom/dchoc/hud/HUDObject;

    array-length v0, v0

    if-ge v1, v0, :cond_3

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemCollection;->mObjects:[Lcom/dchoc/hud/HUDObject;

    aget-object v0, v0, v1

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemCollection;->mObjects:[Lcom/dchoc/hud/HUDObject;

    aget-object v0, v0, v1

    invoke-virtual {v0, p0}, Lcom/dchoc/hud/HUDObject;->setParent(Lcom/dchoc/hud/HUDObject;)V

    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_3
    invoke-virtual {p0}, Lcom/dchoc/hud/HUDItemCollection;->refresh()V

    return-void
.end method


# virtual methods
.method public callback(I)V
    .locals 6

    const/16 v4, 0x9f2

    const/4 v1, 0x0

    const/4 v5, 0x1

    packed-switch p1, :pswitch_data_0

    :goto_0
    :pswitch_0
    invoke-virtual {p0}, Lcom/dchoc/hud/HUDItemCollection;->refresh()V

    return-void

    :pswitch_1
    move v0, v1

    :goto_1
    iget-object v2, p0, Lcom/dchoc/hud/HUDItemCollection;->mCollection:Lcom/dchoc/idead/items/Collection;

    invoke-virtual {v2}, Lcom/dchoc/idead/items/Collection;->getItems()[I

    move-result-object v2

    array-length v2, v2

    if-ge v0, v2, :cond_0

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getInventory()Lcom/dchoc/idead/player/Inventory;

    move-result-object v2

    iget-object v3, p0, Lcom/dchoc/hud/HUDItemCollection;->mCollection:Lcom/dchoc/idead/items/Collection;

    invoke-virtual {v3}, Lcom/dchoc/idead/items/Collection;->getItems()[I

    move-result-object v3

    aget v3, v3, v0

    invoke-static {v3}, Lcom/dchoc/idead/items/ItemManager;->getItem(I)Lcom/dchoc/idead/items/Item;

    move-result-object v3

    invoke-virtual {v2, v3, v5}, Lcom/dchoc/idead/player/Inventory;->removeItem(Lcom/dchoc/idead/items/Item;I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_0
    iget-object v0, p0, Lcom/dchoc/hud/HUDItemCollection;->mCollection:Lcom/dchoc/idead/items/Collection;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/Collection;->getID()I

    move-result v0

    invoke-static {v4, v0, v5}, Lcom/dchoc/idead/missions/MissionManager;->updateCounter(III)V

    const/16 v0, 0x50

    invoke-static {v4, v0, v5}, Lcom/dchoc/idead/missions/MissionManager;->updateCounter(III)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemCollection;->mRewards:[[I

    aget-object v0, v0, v1

    aget v0, v0, v1

    const/16 v2, 0x9

    if-ne v0, v2, :cond_1

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemCollection;->mRewards:[[I

    aget-object v0, v0, v1

    aget v0, v0, v5

    invoke-static {v0}, Lcom/dchoc/idead/player/PlayerProfile;->addCoins(I)V

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->clear()V

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Trade Collection - "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/dchoc/hud/HUDItemCollection;->mRewards:[[I

    aget-object v3, v3, v1

    aget v3, v3, v5

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " Coins"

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

    invoke-virtual {v0, v2, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v2, "Earn Coins"

    invoke-static {v2, v0}, Lcom/flurry/android/FlurryAgent;->logEvent(Ljava/lang/String;Ljava/util/Map;)V

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventParameter;->PRODUCT:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v3, "Coins"

    invoke-virtual {v0, v2, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventParameter;->GAME_CURRENCY_DELTA:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, ""

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/dchoc/hud/HUDItemCollection;->mRewards:[[I

    aget-object v1, v4, v1

    aget v1, v1, v5

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->GAME_CURRENCY_BALANCE:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, ""

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getCoins()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->USER_ACTION:Lcom/dchoc/amagicbox/Constants$EventParameter;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$UserAction;->CONFIRMED:Lcom/dchoc/amagicbox/Constants$UserAction;

    invoke-virtual {v2}, Lcom/dchoc/amagicbox/Constants$UserAction;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->PARAM_1:Lcom/dchoc/amagicbox/Constants$EventParameter;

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

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/DCiDead;->aMBInstance:Lcom/dchoc/amagicbox/AMagicBox;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventGroup;->ECONOMY:Lcom/dchoc/amagicbox/Constants$EventGroup;

    invoke-virtual {v2}, Lcom/dchoc/amagicbox/Constants$EventGroup;->getId()Ljava/lang/String;

    move-result-object v2

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventType;->EARN_GC:Lcom/dchoc/amagicbox/Constants$EventType;

    invoke-virtual {v3}, Lcom/dchoc/amagicbox/Constants$EventType;->getId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3, v0}, Lcom/dchoc/amagicbox/AMagicBox;->trackEvent(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Z

    goto/16 :goto_0

    :cond_1
    iget-object v0, p0, Lcom/dchoc/hud/HUDItemCollection;->mRewards:[[I

    aget-object v0, v0, v1

    aget v0, v0, v5

    invoke-static {v0}, Lcom/dchoc/idead/player/PlayerProfile;->addXp(I)V

    goto/16 :goto_0

    :pswitch_2
    iget-object v0, p0, Lcom/dchoc/hud/HUDItemCollection;->mCollection:Lcom/dchoc/idead/items/Collection;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/Collection;->getItems()[I

    move-result-object v0

    add-int/lit16 v1, p1, -0xfa9

    aget v0, v0, v1

    invoke-static {v0}, Lcom/dchoc/idead/items/ItemManager;->getItem(I)Lcom/dchoc/idead/items/Item;

    move-result-object v0

    invoke-static {v0, v5}, Lcom/dchoc/idead/player/PlayerProfile;->buyItem(Lcom/dchoc/idead/items/Item;I)Lcom/dchoc/idead/player/InventoryItem;

    goto/16 :goto_0

    :pswitch_data_0
    .packed-switch 0xfa3
        :pswitch_1
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
    .end packed-switch
.end method

.method public getCollection()Lcom/dchoc/idead/items/Collection;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemCollection;->mCollection:Lcom/dchoc/idead/items/Collection;

    return-object v0
.end method

.method public pointerEvent(Lcom/dchoc/idead/touch/TouchEvent;)V
    .locals 2

    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Lcom/dchoc/hud/HUDItemCollection;->buttonBuy:[Lcom/dchoc/hud/HUDButton;

    array-length v1, v1

    if-ge v0, v1, :cond_0

    iget-object v1, p0, Lcom/dchoc/hud/HUDItemCollection;->buttonBuy:[Lcom/dchoc/hud/HUDButton;

    aget-object v1, v1, v0

    invoke-virtual {v1, p1}, Lcom/dchoc/hud/HUDButton;->pointerEvent(Lcom/dchoc/idead/touch/TouchEvent;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/dchoc/hud/HUDItemCollection;->buttonTrade:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v0, p1}, Lcom/dchoc/hud/HUDButton;->pointerEvent(Lcom/dchoc/idead/touch/TouchEvent;)V

    return-void
.end method

.method public refresh()V
    .locals 6

    const/4 v3, 0x1

    const/4 v1, 0x0

    move v0, v1

    :goto_0
    iget-object v2, p0, Lcom/dchoc/hud/HUDItemCollection;->collectibleIcons:[Lcom/dchoc/hud/HUDImage;

    array-length v2, v2

    if-ge v0, v2, :cond_0

    iget-object v2, p0, Lcom/dchoc/hud/HUDItemCollection;->amounts:[I

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getInventory()Lcom/dchoc/idead/player/Inventory;

    move-result-object v4

    iget-object v5, p0, Lcom/dchoc/hud/HUDItemCollection;->mCollection:Lcom/dchoc/idead/items/Collection;

    invoke-virtual {v5}, Lcom/dchoc/idead/items/Collection;->getItems()[I

    move-result-object v5

    aget v5, v5, v0

    invoke-static {v5}, Lcom/dchoc/idead/items/ItemManager;->getItem(I)Lcom/dchoc/idead/items/Item;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/dchoc/idead/player/Inventory;->getItemCount(Lcom/dchoc/idead/items/Item;)I

    move-result v4

    aput v4, v2, v0

    iget-object v2, p0, Lcom/dchoc/hud/HUDItemCollection;->collectibleAmounts:[Lcom/dchoc/hud/HUDInteger;

    aget-object v2, v2, v0

    iget-object v4, p0, Lcom/dchoc/hud/HUDItemCollection;->amounts:[I

    aget v4, v4, v0

    invoke-virtual {v2, v4}, Lcom/dchoc/hud/HUDInteger;->setValue(I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_1
    iget-object v2, p0, Lcom/dchoc/hud/HUDItemCollection;->collectibleAmounts:[Lcom/dchoc/hud/HUDInteger;

    array-length v2, v2

    if-ge v0, v2, :cond_2

    iget-object v2, p0, Lcom/dchoc/hud/HUDItemCollection;->collectibleIcons:[Lcom/dchoc/hud/HUDImage;

    aget-object v4, v2, v0

    iget-object v2, p0, Lcom/dchoc/hud/HUDItemCollection;->amounts:[I

    aget v2, v2, v0

    if-nez v2, :cond_1

    move v2, v3

    :goto_2
    invoke-virtual {v4, v2}, Lcom/dchoc/hud/HUDImage;->setSemitransparent(Z)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_1
    move v2, v1

    goto :goto_2

    :cond_2
    iget-object v0, p0, Lcom/dchoc/hud/HUDItemCollection;->buttonTrade:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDButton;->enable()V

    :goto_3
    iget-object v0, p0, Lcom/dchoc/hud/HUDItemCollection;->collectibleAmounts:[Lcom/dchoc/hud/HUDInteger;

    array-length v0, v0

    if-ge v1, v0, :cond_3

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemCollection;->amounts:[I

    aget v0, v0, v1

    if-ge v0, v3, :cond_4

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemCollection;->buttonTrade:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDButton;->disable()V

    :cond_3
    return-void

    :cond_4
    add-int/lit8 v1, v1, 0x1

    goto :goto_3
.end method
