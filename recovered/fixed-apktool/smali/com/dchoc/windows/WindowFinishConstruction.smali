.class public final Lcom/dchoc/windows/WindowFinishConstruction;
.super Lcom/dchoc/windows/Window;


# static fields
.field public static final BUTTON_CLOSE:I = 0x1

.field public static final BUTTON_FINISH:I = 0x2

.field public static final COLLISION_CLOSE:I = 0x0

.field public static final COLLISION_COUNTER_CASH:I = 0x15

.field public static final COLLISION_COUNTER_COINS:I = 0x16

.field public static final COLLISION_COUNTER_FOOD:I = 0x14

.field public static final COLLISION_FINISH:I = 0x1

.field public static final COLLISION_RECTANGLE_SLOTS:I = 0x3

.field public static final COLLISION_SLOT1:I = 0x4

.field public static final COLLISION_SLOT2:I = 0x5

.field public static final COLLISION_SLOT3:I = 0x6

.field public static final COLLISION_SLOT4:I = 0x7

.field public static final COLLISION_TITLE:I = 0x2

.field public static final CRAFTING_MAX:I = 0x2


# instance fields
.field private mButtonFinish:Lcom/dchoc/hud/HUDButton;

.field private mConstruction:Lcom/dchoc/idead/objects/ConstructionObject;

.field private mCounterCash:Lcom/dchoc/hud/HUDCounter;

.field private mCounterCoins:Lcom/dchoc/hud/HUDCounter;

.field private mCounterFood:Lcom/dchoc/hud/HUDCounter;

.field private mRectangleSlots:Lcom/dchoc/hud/RoundRectangle;

.field private mSlot1:Lcom/dchoc/hud/HUDConstructionSlotItem;

.field private mSlot2:Lcom/dchoc/hud/HUDConstructionSlotItem;

.field private mSlot3:Lcom/dchoc/hud/HUDConstructionSlotItem;

.field private mSlot4:Lcom/dchoc/hud/HUDConstructionSlotItem;

.field private mTextTitle:Lcom/dchoc/hud/HUDAutoTextField;


# direct methods
.method public constructor <init>()V
    .locals 6

    invoke-direct {p0}, Lcom/dchoc/windows/Window;-><init>()V

    const v0, 0x13906

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/windows/WindowFinishConstruction;->mBackground:Lcom/dchoc/spriteobject/SpriteObject;

    const v0, 0x10ffe

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/windows/WindowFinishConstruction;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {p0}, Lcom/dchoc/windows/WindowFinishConstruction;->initCollisions()V

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/dchoc/windows/WindowFinishConstruction;->constructCloseButton(I)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowFinishConstruction;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v1, p0, Lcom/dchoc/windows/WindowFinishConstruction;->mButtonClose:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowFinishConstruction;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v1, 0x14

    invoke-virtual {v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v4

    new-instance v0, Lcom/dchoc/hud/HUDCounter;

    const/4 v1, 0x2

    const v2, 0x10462

    invoke-virtual {v4}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v3

    invoke-virtual {v4}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v4

    const/4 v5, 0x0

    invoke-direct/range {v0 .. v5}, Lcom/dchoc/hud/HUDCounter;-><init>(IIIIB)V

    iput-object v0, p0, Lcom/dchoc/windows/WindowFinishConstruction;->mCounterFood:Lcom/dchoc/hud/HUDCounter;

    iget-object v0, p0, Lcom/dchoc/windows/WindowFinishConstruction;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v1, p0, Lcom/dchoc/windows/WindowFinishConstruction;->mCounterFood:Lcom/dchoc/hud/HUDCounter;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowFinishConstruction;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v1, 0x15

    invoke-virtual {v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v4

    new-instance v0, Lcom/dchoc/hud/HUDCounter;

    const/4 v1, 0x1

    const v2, 0x10498

    invoke-virtual {v4}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v3

    invoke-virtual {v4}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v4

    const/4 v5, 0x6

    invoke-direct/range {v0 .. v5}, Lcom/dchoc/hud/HUDCounter;-><init>(IIIIB)V

    iput-object v0, p0, Lcom/dchoc/windows/WindowFinishConstruction;->mCounterCash:Lcom/dchoc/hud/HUDCounter;

    iget-object v0, p0, Lcom/dchoc/windows/WindowFinishConstruction;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v1, p0, Lcom/dchoc/windows/WindowFinishConstruction;->mCounterCash:Lcom/dchoc/hud/HUDCounter;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowFinishConstruction;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v1, 0x16

    invoke-virtual {v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v4

    new-instance v0, Lcom/dchoc/hud/HUDCounter;

    const/4 v1, 0x0

    const v2, 0x1046f

    invoke-virtual {v4}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v3

    invoke-virtual {v4}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v4

    const/4 v5, 0x5

    invoke-direct/range {v0 .. v5}, Lcom/dchoc/hud/HUDCounter;-><init>(IIIIB)V

    iput-object v0, p0, Lcom/dchoc/windows/WindowFinishConstruction;->mCounterCoins:Lcom/dchoc/hud/HUDCounter;

    iget-object v0, p0, Lcom/dchoc/windows/WindowFinishConstruction;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v1, p0, Lcom/dchoc/windows/WindowFinishConstruction;->mCounterCoins:Lcom/dchoc/hud/HUDCounter;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowFinishConstruction;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    new-instance v1, Lcom/dchoc/hud/RoundRectangle;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lcom/dchoc/hud/RoundRectangle;-><init>(I)V

    iput-object v1, p0, Lcom/dchoc/windows/WindowFinishConstruction;->mRectangleSlots:Lcom/dchoc/hud/RoundRectangle;

    iget-object v1, p0, Lcom/dchoc/windows/WindowFinishConstruction;->mRectangleSlots:Lcom/dchoc/hud/RoundRectangle;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v2

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v3

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v4

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v0

    invoke-virtual {v1, v2, v3, v4, v0}, Lcom/dchoc/hud/RoundRectangle;->setSizes(IIII)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowFinishConstruction;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v1, p0, Lcom/dchoc/windows/WindowFinishConstruction;->mRectangleSlots:Lcom/dchoc/hud/RoundRectangle;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowFinishConstruction;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    new-instance v1, Lcom/dchoc/hud/HUDConstructionSlotItem;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v2

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v0

    invoke-direct {v1, v2, v0}, Lcom/dchoc/hud/HUDConstructionSlotItem;-><init>(II)V

    iput-object v1, p0, Lcom/dchoc/windows/WindowFinishConstruction;->mSlot1:Lcom/dchoc/hud/HUDConstructionSlotItem;

    iget-object v0, p0, Lcom/dchoc/windows/WindowFinishConstruction;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v1, p0, Lcom/dchoc/windows/WindowFinishConstruction;->mSlot1:Lcom/dchoc/hud/HUDConstructionSlotItem;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowFinishConstruction;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/4 v1, 0x5

    invoke-virtual {v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    new-instance v1, Lcom/dchoc/hud/HUDConstructionSlotItem;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v2

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v0

    invoke-direct {v1, v2, v0}, Lcom/dchoc/hud/HUDConstructionSlotItem;-><init>(II)V

    iput-object v1, p0, Lcom/dchoc/windows/WindowFinishConstruction;->mSlot2:Lcom/dchoc/hud/HUDConstructionSlotItem;

    iget-object v0, p0, Lcom/dchoc/windows/WindowFinishConstruction;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v1, p0, Lcom/dchoc/windows/WindowFinishConstruction;->mSlot2:Lcom/dchoc/hud/HUDConstructionSlotItem;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowFinishConstruction;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/4 v1, 0x6

    invoke-virtual {v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    new-instance v1, Lcom/dchoc/hud/HUDConstructionSlotItem;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v2

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v0

    invoke-direct {v1, v2, v0}, Lcom/dchoc/hud/HUDConstructionSlotItem;-><init>(II)V

    iput-object v1, p0, Lcom/dchoc/windows/WindowFinishConstruction;->mSlot3:Lcom/dchoc/hud/HUDConstructionSlotItem;

    iget-object v0, p0, Lcom/dchoc/windows/WindowFinishConstruction;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v1, p0, Lcom/dchoc/windows/WindowFinishConstruction;->mSlot3:Lcom/dchoc/hud/HUDConstructionSlotItem;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowFinishConstruction;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/4 v1, 0x7

    invoke-virtual {v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    new-instance v1, Lcom/dchoc/hud/HUDConstructionSlotItem;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v2

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v0

    invoke-direct {v1, v2, v0}, Lcom/dchoc/hud/HUDConstructionSlotItem;-><init>(II)V

    iput-object v1, p0, Lcom/dchoc/windows/WindowFinishConstruction;->mSlot4:Lcom/dchoc/hud/HUDConstructionSlotItem;

    iget-object v0, p0, Lcom/dchoc/windows/WindowFinishConstruction;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v1, p0, Lcom/dchoc/windows/WindowFinishConstruction;->mSlot4:Lcom/dchoc/hud/HUDConstructionSlotItem;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowFinishConstruction;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    new-instance v1, Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v2

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v3

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v4

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v0

    invoke-direct {v1, v2, v3, v4, v0}, Lcom/dchoc/hud/HUDAutoTextField;-><init>(IIII)V

    iput-object v1, p0, Lcom/dchoc/windows/WindowFinishConstruction;->mTextTitle:Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v0, p0, Lcom/dchoc/windows/WindowFinishConstruction;->mTextTitle:Lcom/dchoc/hud/HUDAutoTextField;

    const/4 v1, 0x1

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/hud/HUDAutoTextField;->setCentered(ZZ)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowFinishConstruction;->mTextTitle:Lcom/dchoc/hud/HUDAutoTextField;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDAutoTextField;->setScaleToFit(Z)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowFinishConstruction;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v1, p0, Lcom/dchoc/windows/WindowFinishConstruction;->mTextTitle:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowFinishConstruction;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    new-instance v1, Lcom/dchoc/hud/HUDButton;

    const/4 v2, 0x2

    const/4 v3, 0x2

    invoke-direct {v1, v2, v0, v3}, Lcom/dchoc/hud/HUDButton;-><init>(ILcom/dchoc/spriteobject/CollisionBox;I)V

    iput-object v1, p0, Lcom/dchoc/windows/WindowFinishConstruction;->mButtonFinish:Lcom/dchoc/hud/HUDButton;

    iget-object v0, p0, Lcom/dchoc/windows/WindowFinishConstruction;->mButtonFinish:Lcom/dchoc/hud/HUDButton;

    const/16 v1, 0x38

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDButton;->setText(I)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowFinishConstruction;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v1, p0, Lcom/dchoc/windows/WindowFinishConstruction;->mButtonFinish:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/dchoc/windows/WindowFinishConstruction;->mConstruction:Lcom/dchoc/idead/objects/ConstructionObject;

    return-void
.end method

.method private finish()V
    .locals 9

    const/16 v8, 0x9d8

    const/4 v2, 0x0

    const/4 v7, 0x1

    iget-object v0, p0, Lcom/dchoc/windows/WindowFinishConstruction;->mConstruction:Lcom/dchoc/idead/objects/ConstructionObject;

    invoke-virtual {v0}, Lcom/dchoc/idead/objects/ConstructionObject;->getItem()Lcom/dchoc/idead/items/Item;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/items/ConstructionItem;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/ConstructionItem;->getCollectibleItems()[[I

    move-result-object v3

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getInventory()Lcom/dchoc/idead/player/Inventory;

    move-result-object v4

    move v1, v2

    :goto_0
    array-length v5, v3

    if-ge v1, v5, :cond_0

    aget-object v5, v3, v1

    aget v5, v5, v2

    invoke-static {v5}, Lcom/dchoc/idead/items/ItemManager;->getCollectible(I)Lcom/dchoc/idead/items/CollectibleItem;

    move-result-object v5

    aget-object v6, v3, v1

    aget v6, v6, v7

    invoke-virtual {v4, v5, v6}, Lcom/dchoc/idead/player/Inventory;->removeItem(Lcom/dchoc/idead/items/Item;I)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lcom/dchoc/windows/WindowFinishConstruction;->mConstruction:Lcom/dchoc/idead/objects/ConstructionObject;

    const/4 v2, 0x2

    invoke-virtual {v1, v2}, Lcom/dchoc/idead/objects/ConstructionObject;->changeState(I)V

    invoke-virtual {v0}, Lcom/dchoc/idead/items/ConstructionItem;->getID()I

    move-result v0

    invoke-static {v8, v0, v7}, Lcom/dchoc/idead/missions/MissionManager;->updateCounter(III)V

    const/16 v0, 0x50

    invoke-static {v8, v0, v7}, Lcom/dchoc/idead/missions/MissionManager;->updateCounter(III)V

    invoke-static {}, Lcom/dchoc/hud/WindowManager;->closeWindow()V

    return-void
.end method


# virtual methods
.method public callback(I)V
    .locals 2

    packed-switch p1, :pswitch_data_0

    :goto_0
    :pswitch_0
    return-void

    :pswitch_1
    invoke-static {}, Lcom/dchoc/hud/WindowManager;->closeWindow()V

    goto :goto_0

    :pswitch_2
    invoke-direct {p0}, Lcom/dchoc/windows/WindowFinishConstruction;->finish()V

    goto :goto_0

    :pswitch_3
    iget-object v1, p0, Lcom/dchoc/windows/WindowFinishConstruction;->mButtonFinish:Lcom/dchoc/hud/HUDButton;

    iget-object v0, p0, Lcom/dchoc/windows/WindowFinishConstruction;->mSlot1:Lcom/dchoc/hud/HUDConstructionSlotItem;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDConstructionSlotItem;->isValueReached()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/windows/WindowFinishConstruction;->mSlot2:Lcom/dchoc/hud/HUDConstructionSlotItem;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDConstructionSlotItem;->isValueReached()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/windows/WindowFinishConstruction;->mSlot3:Lcom/dchoc/hud/HUDConstructionSlotItem;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDConstructionSlotItem;->isValueReached()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/windows/WindowFinishConstruction;->mSlot4:Lcom/dchoc/hud/HUDConstructionSlotItem;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDConstructionSlotItem;->isValueReached()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_1
    invoke-virtual {v1, v0}, Lcom/dchoc/hud/HUDButton;->setEnabled(Z)V

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    nop

    :pswitch_data_0
    .packed-switch -0x1
        :pswitch_3
        :pswitch_0
        :pswitch_1
        :pswitch_2
    .end packed-switch
.end method

.method public setConstruction(Lcom/dchoc/idead/objects/ConstructionObject;)V
    .locals 11

    const/16 v1, 0x678

    const/4 v10, 0x3

    const/4 v9, 0x2

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-nez p1, :cond_0

    :goto_0
    return-void

    :cond_0
    iput-object p1, p0, Lcom/dchoc/windows/WindowFinishConstruction;->mConstruction:Lcom/dchoc/idead/objects/ConstructionObject;

    invoke-virtual {p1}, Lcom/dchoc/idead/objects/ConstructionObject;->getItem()Lcom/dchoc/idead/items/Item;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/items/ConstructionItem;

    const/4 v2, -0x1

    invoke-virtual {v0}, Lcom/dchoc/idead/items/ConstructionItem;->getID()I

    move-result v5

    sparse-switch v5, :sswitch_data_0

    move v1, v2

    :goto_1
    :sswitch_0
    iget-object v2, p0, Lcom/dchoc/windows/WindowFinishConstruction;->mTextTitle:Lcom/dchoc/hud/HUDAutoTextField;

    const/4 v5, 0x5

    invoke-static {v5}, Lcom/dchoc/DCiDead;->getFont(I)Lcom/dchoc/imagefont/ImageFont;

    move-result-object v5

    invoke-virtual {v2, v1, v5}, Lcom/dchoc/hud/HUDAutoTextField;->setText(ILcom/dchoc/imagefont/ImageFont;)V

    invoke-virtual {v0}, Lcom/dchoc/idead/items/ConstructionItem;->getCollectibleItems()[[I

    move-result-object v0

    aget-object v1, v0, v4

    aget v1, v1, v4

    invoke-static {v1}, Lcom/dchoc/idead/items/ItemManager;->getCollectible(I)Lcom/dchoc/idead/items/CollectibleItem;

    move-result-object v1

    aget-object v2, v0, v3

    aget v2, v2, v4

    invoke-static {v2}, Lcom/dchoc/idead/items/ItemManager;->getCollectible(I)Lcom/dchoc/idead/items/CollectibleItem;

    move-result-object v2

    aget-object v5, v0, v9

    aget v5, v5, v4

    invoke-static {v5}, Lcom/dchoc/idead/items/ItemManager;->getCollectible(I)Lcom/dchoc/idead/items/CollectibleItem;

    move-result-object v5

    aget-object v6, v0, v10

    aget v6, v6, v4

    invoke-static {v6}, Lcom/dchoc/idead/items/ItemManager;->getCollectible(I)Lcom/dchoc/idead/items/CollectibleItem;

    move-result-object v6

    iget-object v7, p0, Lcom/dchoc/windows/WindowFinishConstruction;->mSlot1:Lcom/dchoc/hud/HUDConstructionSlotItem;

    aget-object v8, v0, v4

    aget v8, v8, v3

    invoke-virtual {v7, v1, v8}, Lcom/dchoc/hud/HUDConstructionSlotItem;->setValues(Lcom/dchoc/idead/items/Item;I)V

    iget-object v1, p0, Lcom/dchoc/windows/WindowFinishConstruction;->mSlot2:Lcom/dchoc/hud/HUDConstructionSlotItem;

    aget-object v7, v0, v3

    aget v7, v7, v3

    invoke-virtual {v1, v2, v7}, Lcom/dchoc/hud/HUDConstructionSlotItem;->setValues(Lcom/dchoc/idead/items/Item;I)V

    iget-object v1, p0, Lcom/dchoc/windows/WindowFinishConstruction;->mSlot3:Lcom/dchoc/hud/HUDConstructionSlotItem;

    aget-object v2, v0, v9

    aget v2, v2, v3

    invoke-virtual {v1, v5, v2}, Lcom/dchoc/hud/HUDConstructionSlotItem;->setValues(Lcom/dchoc/idead/items/Item;I)V

    iget-object v1, p0, Lcom/dchoc/windows/WindowFinishConstruction;->mSlot4:Lcom/dchoc/hud/HUDConstructionSlotItem;

    aget-object v0, v0, v10

    aget v0, v0, v3

    invoke-virtual {v1, v6, v0}, Lcom/dchoc/hud/HUDConstructionSlotItem;->setValues(Lcom/dchoc/idead/items/Item;I)V

    iget-object v1, p0, Lcom/dchoc/windows/WindowFinishConstruction;->mButtonFinish:Lcom/dchoc/hud/HUDButton;

    iget-object v0, p0, Lcom/dchoc/windows/WindowFinishConstruction;->mSlot1:Lcom/dchoc/hud/HUDConstructionSlotItem;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDConstructionSlotItem;->isValueReached()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/dchoc/windows/WindowFinishConstruction;->mSlot2:Lcom/dchoc/hud/HUDConstructionSlotItem;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDConstructionSlotItem;->isValueReached()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/dchoc/windows/WindowFinishConstruction;->mSlot3:Lcom/dchoc/hud/HUDConstructionSlotItem;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDConstructionSlotItem;->isValueReached()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/dchoc/windows/WindowFinishConstruction;->mSlot4:Lcom/dchoc/hud/HUDConstructionSlotItem;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDConstructionSlotItem;->isValueReached()Z

    move-result v0

    if-eqz v0, :cond_1

    move v0, v3

    :goto_2
    invoke-virtual {v1, v0}, Lcom/dchoc/hud/HUDButton;->setEnabled(Z)V

    goto/16 :goto_0

    :sswitch_1
    const/16 v1, 0x677

    goto :goto_1

    :sswitch_2
    const/16 v1, 0x67a

    goto :goto_1

    :sswitch_3
    const/16 v1, 0x679

    goto/16 :goto_1

    :sswitch_4
    const/16 v1, 0x67b

    goto/16 :goto_1

    :cond_1
    move v0, v4

    goto :goto_2

    :sswitch_data_0
    .sparse-switch
        0x94 -> :sswitch_1
        0x97 -> :sswitch_0
        0x9b -> :sswitch_4
        0x9e -> :sswitch_2
        0xa2 -> :sswitch_3
        0xa6 -> :sswitch_0
    .end sparse-switch
.end method
