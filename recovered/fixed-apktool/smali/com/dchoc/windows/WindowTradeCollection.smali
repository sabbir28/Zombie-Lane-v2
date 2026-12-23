.class public final Lcom/dchoc/windows/WindowTradeCollection;
.super Lcom/dchoc/windows/Window;


# static fields
.field private static mBack:Lcom/dchoc/hud/RoundRectangle;

.field private static mButtonSkip:Lcom/dchoc/hud/HUDButton;

.field private static mButtonTrade:Lcom/dchoc/hud/HUDButton;

.field private static mCurrentCollection:Lcom/dchoc/idead/items/Collection;

.field private static mIcons:[Lcom/dchoc/hud/HUDImage;

.field private static mSlot:Lcom/dchoc/hud/SlotBackground;


# instance fields
.field private mCollectionTitle:Lcom/dchoc/hud/HUDAutoTextField;

.field private mRewardDescription:Lcom/dchoc/hud/HUDAutoTextField;

.field private mTitle:Lcom/dchoc/hud/HUDAutoTextField;

.field private mWouldYouLike:Lcom/dchoc/hud/HUDAutoTextField;


# direct methods
.method public constructor <init>()V
    .locals 9

    const/4 v8, 0x5

    const/4 v7, 0x3

    const/4 v6, 0x2

    const/4 v1, 0x0

    const/4 v5, 0x1

    invoke-direct {p0}, Lcom/dchoc/windows/Window;-><init>()V

    const v0, 0x1390a

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/windows/WindowTradeCollection;->mBackground:Lcom/dchoc/spriteobject/SpriteObject;

    const v0, 0x13b4a

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/windows/WindowTradeCollection;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {p0}, Lcom/dchoc/windows/WindowTradeCollection;->initCollisions()V

    new-instance v0, Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {p0, v5}, Lcom/dchoc/windows/WindowTradeCollection;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    invoke-direct {v0, v2}, Lcom/dchoc/hud/HUDAutoTextField;-><init>(Lcom/dchoc/spriteobject/CollisionBox;)V

    iput-object v0, p0, Lcom/dchoc/windows/WindowTradeCollection;->mTitle:Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v0, p0, Lcom/dchoc/windows/WindowTradeCollection;->mTitle:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v5, v5}, Lcom/dchoc/hud/HUDAutoTextField;->setCentered(ZZ)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowTradeCollection;->mTitle:Lcom/dchoc/hud/HUDAutoTextField;

    const/16 v2, 0x60f

    invoke-static {v8}, Lcom/dchoc/DCiDead;->getFont(I)Lcom/dchoc/imagefont/ImageFont;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Lcom/dchoc/hud/HUDAutoTextField;->setText(ILcom/dchoc/imagefont/ImageFont;)V

    new-instance v0, Lcom/dchoc/hud/RoundRectangle;

    invoke-direct {v0, v1}, Lcom/dchoc/hud/RoundRectangle;-><init>(I)V

    sput-object v0, Lcom/dchoc/windows/WindowTradeCollection;->mBack:Lcom/dchoc/hud/RoundRectangle;

    sget-object v0, Lcom/dchoc/windows/WindowTradeCollection;->mBack:Lcom/dchoc/hud/RoundRectangle;

    iget-object v2, p0, Lcom/dchoc/windows/WindowTradeCollection;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v2, v6}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/RoundRectangle;->setSizes(Lcom/dchoc/spriteobject/CollisionBox;)V

    new-instance v0, Lcom/dchoc/hud/SlotBackground;

    iget-object v2, p0, Lcom/dchoc/windows/WindowTradeCollection;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v3, 0x9

    invoke-virtual {v2, v3}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    invoke-direct {v0, v2}, Lcom/dchoc/hud/SlotBackground;-><init>(Lcom/dchoc/spriteobject/CollisionBox;)V

    sput-object v0, Lcom/dchoc/windows/WindowTradeCollection;->mSlot:Lcom/dchoc/hud/SlotBackground;

    new-instance v0, Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v2, p0, Lcom/dchoc/windows/WindowTradeCollection;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v2, v8}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    invoke-direct {v0, v2}, Lcom/dchoc/hud/HUDAutoTextField;-><init>(Lcom/dchoc/spriteobject/CollisionBox;)V

    iput-object v0, p0, Lcom/dchoc/windows/WindowTradeCollection;->mCollectionTitle:Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v0, p0, Lcom/dchoc/windows/WindowTradeCollection;->mCollectionTitle:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v5, v1}, Lcom/dchoc/hud/HUDAutoTextField;->setCentered(ZZ)V

    new-instance v0, Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v2, p0, Lcom/dchoc/windows/WindowTradeCollection;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/4 v3, 0x6

    invoke-virtual {v2, v3}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    invoke-direct {v0, v2}, Lcom/dchoc/hud/HUDAutoTextField;-><init>(Lcom/dchoc/spriteobject/CollisionBox;)V

    iput-object v0, p0, Lcom/dchoc/windows/WindowTradeCollection;->mRewardDescription:Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v0, p0, Lcom/dchoc/windows/WindowTradeCollection;->mRewardDescription:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v5, v1}, Lcom/dchoc/hud/HUDAutoTextField;->setCentered(ZZ)V

    new-instance v0, Lcom/dchoc/hud/HUDButton;

    const v2, 0xc738

    const/4 v3, 0x0

    const/4 v4, 0x6

    invoke-direct {v0, v2, v3, v4}, Lcom/dchoc/hud/HUDButton;-><init>(ILcom/dchoc/spriteobject/CollisionBox;I)V

    sput-object v0, Lcom/dchoc/windows/WindowTradeCollection;->mButtonSkip:Lcom/dchoc/hud/HUDButton;

    sget-object v0, Lcom/dchoc/windows/WindowTradeCollection;->mButtonSkip:Lcom/dchoc/hud/HUDButton;

    const/16 v2, 0x68

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDButton;->setText(I)V

    new-instance v0, Lcom/dchoc/hud/HUDButton;

    const v2, 0xc739

    const/4 v3, 0x0

    invoke-direct {v0, v2, v3, v7}, Lcom/dchoc/hud/HUDButton;-><init>(ILcom/dchoc/spriteobject/CollisionBox;I)V

    sput-object v0, Lcom/dchoc/windows/WindowTradeCollection;->mButtonTrade:Lcom/dchoc/hud/HUDButton;

    sget-object v0, Lcom/dchoc/windows/WindowTradeCollection;->mButtonTrade:Lcom/dchoc/hud/HUDButton;

    const/16 v2, 0x69b

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDButton;->setText(I)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowTradeCollection;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, v6}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v0

    sget-object v2, Lcom/dchoc/windows/WindowTradeCollection;->mButtonSkip:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v2}, Lcom/dchoc/hud/HUDButton;->getWidth()I

    move-result v2

    sget-object v3, Lcom/dchoc/windows/WindowTradeCollection;->mButtonTrade:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v3}, Lcom/dchoc/hud/HUDButton;->getWidth()I

    move-result v3

    add-int/2addr v2, v3

    sub-int/2addr v0, v2

    div-int/lit8 v0, v0, 0x3

    iget-object v2, p0, Lcom/dchoc/windows/WindowTradeCollection;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v2, v6}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v2

    iget-object v3, p0, Lcom/dchoc/windows/WindowTradeCollection;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v3, v6}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v3

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v3

    add-int/2addr v2, v3

    sget-object v3, Lcom/dchoc/windows/WindowTradeCollection;->mButtonSkip:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v3}, Lcom/dchoc/hud/HUDButton;->getHeight()I

    move-result v3

    div-int/lit8 v3, v3, 0x2

    sub-int/2addr v2, v3

    sget-object v3, Lcom/dchoc/windows/WindowTradeCollection;->mButtonSkip:Lcom/dchoc/hud/HUDButton;

    iget-object v4, p0, Lcom/dchoc/windows/WindowTradeCollection;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v4, v6}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v4

    invoke-virtual {v4}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v4

    add-int/2addr v4, v0

    invoke-virtual {v3, v4, v2}, Lcom/dchoc/hud/HUDButton;->setPosition(II)V

    sget-object v3, Lcom/dchoc/windows/WindowTradeCollection;->mButtonTrade:Lcom/dchoc/hud/HUDButton;

    iget-object v4, p0, Lcom/dchoc/windows/WindowTradeCollection;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v4, v6}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v4

    invoke-virtual {v4}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v4

    mul-int/lit8 v0, v0, 0x2

    add-int/2addr v0, v4

    sget-object v4, Lcom/dchoc/windows/WindowTradeCollection;->mButtonSkip:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v4}, Lcom/dchoc/hud/HUDButton;->getWidth()I

    move-result v4

    add-int/2addr v0, v4

    invoke-virtual {v3, v0, v2}, Lcom/dchoc/hud/HUDButton;->setPosition(II)V

    new-instance v0, Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v2, p0, Lcom/dchoc/windows/WindowTradeCollection;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/4 v3, 0x4

    invoke-virtual {v2, v3}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    invoke-direct {v0, v2}, Lcom/dchoc/hud/HUDAutoTextField;-><init>(Lcom/dchoc/spriteobject/CollisionBox;)V

    iput-object v0, p0, Lcom/dchoc/windows/WindowTradeCollection;->mWouldYouLike:Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v0, p0, Lcom/dchoc/windows/WindowTradeCollection;->mWouldYouLike:Lcom/dchoc/hud/HUDAutoTextField;

    const/16 v2, 0x610

    invoke-virtual {v0, v2, v7}, Lcom/dchoc/hud/HUDAutoTextField;->setText(II)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowTradeCollection;->mWouldYouLike:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v5, v5}, Lcom/dchoc/hud/HUDAutoTextField;->setCentered(ZZ)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowTradeCollection;->mWouldYouLike:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v5}, Lcom/dchoc/hud/HUDAutoTextField;->setSplitUsingWidth(Z)V

    new-array v0, v8, [Lcom/dchoc/hud/HUDImage;

    sput-object v0, Lcom/dchoc/windows/WindowTradeCollection;->mIcons:[Lcom/dchoc/hud/HUDImage;

    move v0, v1

    :goto_0
    sget-object v2, Lcom/dchoc/windows/WindowTradeCollection;->mIcons:[Lcom/dchoc/hud/HUDImage;

    array-length v2, v2

    if-ge v0, v2, :cond_0

    sget-object v2, Lcom/dchoc/windows/WindowTradeCollection;->mIcons:[Lcom/dchoc/hud/HUDImage;

    new-instance v3, Lcom/dchoc/hud/HUDImage;

    invoke-direct {v3}, Lcom/dchoc/hud/HUDImage;-><init>()V

    aput-object v3, v2, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/dchoc/windows/WindowTradeCollection;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v2, p0, Lcom/dchoc/windows/WindowTradeCollection;->mTitle:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowTradeCollection;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v2, Lcom/dchoc/windows/WindowTradeCollection;->mBack:Lcom/dchoc/hud/RoundRectangle;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowTradeCollection;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v2, Lcom/dchoc/windows/WindowTradeCollection;->mSlot:Lcom/dchoc/hud/SlotBackground;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowTradeCollection;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v2, p0, Lcom/dchoc/windows/WindowTradeCollection;->mCollectionTitle:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowTradeCollection;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v2, Lcom/dchoc/windows/WindowTradeCollection;->mIcons:[Lcom/dchoc/hud/HUDImage;

    aget-object v1, v2, v1

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowTradeCollection;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowTradeCollection;->mIcons:[Lcom/dchoc/hud/HUDImage;

    aget-object v1, v1, v5

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowTradeCollection;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowTradeCollection;->mIcons:[Lcom/dchoc/hud/HUDImage;

    aget-object v1, v1, v6

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowTradeCollection;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowTradeCollection;->mIcons:[Lcom/dchoc/hud/HUDImage;

    aget-object v1, v1, v7

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowTradeCollection;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowTradeCollection;->mIcons:[Lcom/dchoc/hud/HUDImage;

    const/4 v2, 0x4

    aget-object v1, v1, v2

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowTradeCollection;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v1, p0, Lcom/dchoc/windows/WindowTradeCollection;->mRewardDescription:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowTradeCollection;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v1, p0, Lcom/dchoc/windows/WindowTradeCollection;->mWouldYouLike:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowTradeCollection;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowTradeCollection;->mButtonSkip:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowTradeCollection;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowTradeCollection;->mButtonTrade:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    return-void
.end method


# virtual methods
.method public callback(I)V
    .locals 2

    const/16 v0, 0x14

    packed-switch p1, :pswitch_data_0

    :goto_0
    return-void

    :pswitch_0
    invoke-static {}, Lcom/dchoc/hud/WindowManager;->closeWindow()V

    goto :goto_0

    :pswitch_1
    invoke-static {}, Lcom/dchoc/hud/WindowManager;->closeWindow()V

    invoke-static {v0}, Lcom/dchoc/hud/WindowManager;->openWindow(I)V

    invoke-static {v0}, Lcom/dchoc/hud/WindowManager;->getWindow(I)Lcom/dchoc/windows/Window;

    move-result-object v0

    check-cast v0, Lcom/dchoc/windows/WindowStuff;

    const/16 v1, 0x3e9

    invoke-virtual {v0, v1}, Lcom/dchoc/windows/WindowStuff;->openTab(I)V

    sget-object v1, Lcom/dchoc/windows/WindowTradeCollection;->mCurrentCollection:Lcom/dchoc/idead/items/Collection;

    invoke-virtual {v0, v1}, Lcom/dchoc/windows/WindowStuff;->scrollToCollection(Lcom/dchoc/idead/items/Collection;)V

    goto :goto_0

    nop

    :pswitch_data_0
    .packed-switch 0xc738
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method public setCollection(Lcom/dchoc/idead/items/Collection;)V
    .locals 7

    const/4 v1, 0x0

    const/4 v6, 0x3

    sput-object p1, Lcom/dchoc/windows/WindowTradeCollection;->mCurrentCollection:Lcom/dchoc/idead/items/Collection;

    iget-object v0, p0, Lcom/dchoc/windows/WindowTradeCollection;->mCollectionTitle:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {p1}, Lcom/dchoc/idead/items/Collection;->getTitleID()I

    move-result v2

    const/4 v3, 0x4

    invoke-virtual {v0, v2, v3}, Lcom/dchoc/hud/HUDAutoTextField;->setText(II)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowTradeCollection;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, v6}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v0

    div-int/lit8 v2, v0, 0x5

    move v0, v1

    :goto_0
    sget-object v3, Lcom/dchoc/windows/WindowTradeCollection;->mIcons:[Lcom/dchoc/hud/HUDImage;

    array-length v3, v3

    if-ge v0, v3, :cond_0

    sget-object v3, Lcom/dchoc/windows/WindowTradeCollection;->mIcons:[Lcom/dchoc/hud/HUDImage;

    aget-object v3, v3, v0

    invoke-virtual {p1}, Lcom/dchoc/idead/items/Collection;->getItems()[I

    move-result-object v4

    aget v4, v4, v0

    invoke-static {v4}, Lcom/dchoc/idead/items/ItemManager;->getItem(I)Lcom/dchoc/idead/items/Item;

    move-result-object v4

    invoke-virtual {v4}, Lcom/dchoc/idead/items/Item;->getIconAnimation()Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/dchoc/hud/HUDImage;->setImage(Lcom/dchoc/spriteobject/SpriteObject;)V

    sget-object v3, Lcom/dchoc/windows/WindowTradeCollection;->mIcons:[Lcom/dchoc/hud/HUDImage;

    aget-object v3, v3, v0

    iget-object v4, p0, Lcom/dchoc/windows/WindowTradeCollection;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v4, v6}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v4

    invoke-virtual {v4}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v4

    iget-object v5, p0, Lcom/dchoc/windows/WindowTradeCollection;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v5, v6}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v5

    invoke-virtual {v5}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v5

    div-int/lit8 v5, v5, 0x2

    add-int/2addr v4, v5

    invoke-virtual {v3, v4}, Lcom/dchoc/hud/HUDImage;->setPositionY(I)V

    sget-object v3, Lcom/dchoc/windows/WindowTradeCollection;->mIcons:[Lcom/dchoc/hud/HUDImage;

    aget-object v3, v3, v0

    iget-object v4, p0, Lcom/dchoc/windows/WindowTradeCollection;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v4, v6}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v4

    invoke-virtual {v4}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v4

    div-int/lit8 v5, v2, 0x2

    add-int/2addr v4, v5

    mul-int v5, v2, v0

    add-int/2addr v4, v5

    invoke-virtual {v3, v4}, Lcom/dchoc/hud/HUDImage;->setPositionX(I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    iget-object v2, p0, Lcom/dchoc/windows/WindowTradeCollection;->mRewardDescription:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {p1}, Lcom/dchoc/idead/items/Collection;->getRewardAmount()[[I

    move-result-object v0

    aget-object v0, v0, v1

    aget v0, v0, v1

    const/16 v3, 0x9

    if-ne v0, v3, :cond_1

    const/16 v0, 0xa5

    :goto_1
    invoke-virtual {p1}, Lcom/dchoc/idead/items/Collection;->getRewardAmount()[[I

    move-result-object v3

    aget-object v1, v3, v1

    const/4 v3, 0x1

    aget v1, v1, v3

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v3, -0x1

    invoke-virtual {v2, v0, v6, v1, v3}, Lcom/dchoc/hud/HUDAutoTextField;->setText(IILjava/lang/String;I)V

    return-void

    :cond_1
    const/16 v0, 0xa6

    goto :goto_1
.end method
