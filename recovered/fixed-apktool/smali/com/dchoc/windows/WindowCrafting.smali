.class public final Lcom/dchoc/windows/WindowCrafting;
.super Lcom/dchoc/windows/Window;


# static fields
.field public static final BUTTON_CLOSE:I = 0x1

.field public static final BUTTON_CRAFT_ITEM:I = 0x4

.field public static final BUTTON_UPGRADE:I = 0x2

.field public static final COLLISION_CLOSE:I = 0x0

.field public static final COLLISION_COUNTER_CASH:I = 0x14

.field public static final COLLISION_RECTANGLE_SLOTS:I = 0x3

.field public static final COLLISION_SLOT1:I = 0x4

.field public static final COLLISION_SLOT2:I = 0x5

.field public static final COLLISION_TITLE:I = 0x2

.field public static final COLLISION_UPGRADE:I = 0x6

.field public static final COLLISION_UPGRADE_ITEM:I = 0x9

.field public static final COLLISION_UPGRADE_TEXT:I = 0x7

.field public static final CRAFTING_MAX:I = 0x2


# instance fields
.field private mButtonUpgrade:Lcom/dchoc/hud/HUDButton;

.field private mConstruction:Lcom/dchoc/idead/objects/ConstructionObject;

.field private mCounterCash:Lcom/dchoc/hud/HUDCounter;

.field private mCraftingSlot1:Lcom/dchoc/hud/HUDCraftingSlot;

.field private mCraftingSlot2:Lcom/dchoc/hud/HUDCraftingSlot;

.field private mRectangleSlots:Lcom/dchoc/hud/RoundRectangle;

.field private mSlot1:Lcom/dchoc/hud/SlotBackground;

.field private mSlot2:Lcom/dchoc/hud/SlotBackground;

.field private mSlotItemUpgrade:Lcom/dchoc/hud/HUDCraftingSlotItem;

.field private mTextLocked:Lcom/dchoc/hud/HUDAutoTextField;

.field private mTextTitle:Lcom/dchoc/hud/HUDAutoTextField;

.field private mTextUpgrade:Lcom/dchoc/hud/HUDAutoTextField;


# direct methods
.method public constructor <init>()V
    .locals 10

    const/4 v9, 0x5

    const/4 v8, 0x4

    const/4 v7, 0x0

    const/4 v6, 0x2

    const/4 v1, 0x1

    invoke-direct {p0}, Lcom/dchoc/windows/Window;-><init>()V

    const v0, 0x13906

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/windows/WindowCrafting;->mBackground:Lcom/dchoc/spriteobject/SpriteObject;

    const v0, 0x1091a

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/windows/WindowCrafting;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {p0}, Lcom/dchoc/windows/WindowCrafting;->initCollisions()V

    invoke-virtual {p0, v1}, Lcom/dchoc/windows/WindowCrafting;->constructCloseButton(I)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowCrafting;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v2, p0, Lcom/dchoc/windows/WindowCrafting;->mButtonClose:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowCrafting;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v2, 0x14

    invoke-virtual {v0, v2}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v4

    new-instance v0, Lcom/dchoc/hud/HUDCounter;

    const v2, 0x10498

    invoke-virtual {v4}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v3

    invoke-virtual {v4}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v4

    const/4 v5, 0x6

    invoke-direct/range {v0 .. v5}, Lcom/dchoc/hud/HUDCounter;-><init>(IIIIB)V

    iput-object v0, p0, Lcom/dchoc/windows/WindowCrafting;->mCounterCash:Lcom/dchoc/hud/HUDCounter;

    iget-object v0, p0, Lcom/dchoc/windows/WindowCrafting;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v2, p0, Lcom/dchoc/windows/WindowCrafting;->mCounterCash:Lcom/dchoc/hud/HUDCounter;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowCrafting;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/4 v2, 0x3

    invoke-virtual {v0, v2}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    new-instance v2, Lcom/dchoc/hud/RoundRectangle;

    invoke-direct {v2, v7}, Lcom/dchoc/hud/RoundRectangle;-><init>(I)V

    iput-object v2, p0, Lcom/dchoc/windows/WindowCrafting;->mRectangleSlots:Lcom/dchoc/hud/RoundRectangle;

    iget-object v2, p0, Lcom/dchoc/windows/WindowCrafting;->mRectangleSlots:Lcom/dchoc/hud/RoundRectangle;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v3

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v4

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v5

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v0

    invoke-virtual {v2, v3, v4, v5, v0}, Lcom/dchoc/hud/RoundRectangle;->setSizes(IIII)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowCrafting;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v2, p0, Lcom/dchoc/windows/WindowCrafting;->mRectangleSlots:Lcom/dchoc/hud/RoundRectangle;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowCrafting;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, v8}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    new-instance v2, Lcom/dchoc/hud/SlotBackground;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v3

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v4

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v5

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v0

    invoke-direct {v2, v3, v4, v5, v0}, Lcom/dchoc/hud/SlotBackground;-><init>(IIII)V

    iput-object v2, p0, Lcom/dchoc/windows/WindowCrafting;->mSlot1:Lcom/dchoc/hud/SlotBackground;

    iget-object v0, p0, Lcom/dchoc/windows/WindowCrafting;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v2, p0, Lcom/dchoc/windows/WindowCrafting;->mSlot1:Lcom/dchoc/hud/SlotBackground;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowCrafting;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, v9}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    new-instance v2, Lcom/dchoc/hud/SlotBackground;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v3

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v4

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v5

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v0

    invoke-direct {v2, v3, v4, v5, v0}, Lcom/dchoc/hud/SlotBackground;-><init>(IIII)V

    iput-object v2, p0, Lcom/dchoc/windows/WindowCrafting;->mSlot2:Lcom/dchoc/hud/SlotBackground;

    iget-object v0, p0, Lcom/dchoc/windows/WindowCrafting;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v2, p0, Lcom/dchoc/windows/WindowCrafting;->mSlot2:Lcom/dchoc/hud/SlotBackground;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    new-instance v0, Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v2, p0, Lcom/dchoc/windows/WindowCrafting;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v2, v6}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    invoke-direct {v0, v2}, Lcom/dchoc/hud/HUDAutoTextField;-><init>(Lcom/dchoc/spriteobject/CollisionBox;)V

    iput-object v0, p0, Lcom/dchoc/windows/WindowCrafting;->mTextTitle:Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v0, p0, Lcom/dchoc/windows/WindowCrafting;->mTextTitle:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v7, v1}, Lcom/dchoc/hud/HUDAutoTextField;->setCentered(ZZ)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowCrafting;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v2, p0, Lcom/dchoc/windows/WindowCrafting;->mTextTitle:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    new-instance v0, Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v2, p0, Lcom/dchoc/windows/WindowCrafting;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v2, v9}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    invoke-direct {v0, v2}, Lcom/dchoc/hud/HUDAutoTextField;-><init>(Lcom/dchoc/spriteobject/CollisionBox;)V

    iput-object v0, p0, Lcom/dchoc/windows/WindowCrafting;->mTextLocked:Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v0, p0, Lcom/dchoc/windows/WindowCrafting;->mTextLocked:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v1, v1}, Lcom/dchoc/hud/HUDAutoTextField;->setCentered(ZZ)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowCrafting;->mTextLocked:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDAutoTextField;->setSplitUsingWidth(Z)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowCrafting;->mTextLocked:Lcom/dchoc/hud/HUDAutoTextField;

    const/16 v2, 0x25

    invoke-static {v2}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v6}, Lcom/dchoc/DCiDead;->getFont(I)Lcom/dchoc/imagefont/ImageFont;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Lcom/dchoc/hud/HUDAutoTextField;->setText(Ljava/lang/String;Lcom/dchoc/imagefont/ImageFont;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowCrafting;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v2, p0, Lcom/dchoc/windows/WindowCrafting;->mTextLocked:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    new-instance v0, Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v2, p0, Lcom/dchoc/windows/WindowCrafting;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/4 v3, 0x7

    invoke-virtual {v2, v3}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    invoke-direct {v0, v2}, Lcom/dchoc/hud/HUDAutoTextField;-><init>(Lcom/dchoc/spriteobject/CollisionBox;)V

    iput-object v0, p0, Lcom/dchoc/windows/WindowCrafting;->mTextUpgrade:Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v0, p0, Lcom/dchoc/windows/WindowCrafting;->mTextUpgrade:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v7, v1}, Lcom/dchoc/hud/HUDAutoTextField;->setCentered(ZZ)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowCrafting;->mTextUpgrade:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDAutoTextField;->setSplitUsingWidth(Z)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowCrafting;->mTextUpgrade:Lcom/dchoc/hud/HUDAutoTextField;

    const/16 v2, 0x66e

    invoke-static {v8}, Lcom/dchoc/DCiDead;->getFont(I)Lcom/dchoc/imagefont/ImageFont;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Lcom/dchoc/hud/HUDAutoTextField;->setText(ILcom/dchoc/imagefont/ImageFont;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowCrafting;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v2, p0, Lcom/dchoc/windows/WindowCrafting;->mTextUpgrade:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowCrafting;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/4 v2, 0x6

    invoke-virtual {v0, v2}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    new-instance v2, Lcom/dchoc/hud/HUDButton;

    invoke-direct {v2, v6, v0, v6}, Lcom/dchoc/hud/HUDButton;-><init>(ILcom/dchoc/spriteobject/CollisionBox;I)V

    iput-object v2, p0, Lcom/dchoc/windows/WindowCrafting;->mButtonUpgrade:Lcom/dchoc/hud/HUDButton;

    iget-object v0, p0, Lcom/dchoc/windows/WindowCrafting;->mButtonUpgrade:Lcom/dchoc/hud/HUDButton;

    const/16 v2, 0x827

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDButton;->setText(I)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowCrafting;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v2, p0, Lcom/dchoc/windows/WindowCrafting;->mButtonUpgrade:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowCrafting;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v2, 0x9

    invoke-virtual {v0, v2}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    new-instance v2, Lcom/dchoc/hud/HUDCraftingSlotItem;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v3

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v0

    invoke-direct {v2, v3, v0}, Lcom/dchoc/hud/HUDCraftingSlotItem;-><init>(II)V

    iput-object v2, p0, Lcom/dchoc/windows/WindowCrafting;->mSlotItemUpgrade:Lcom/dchoc/hud/HUDCraftingSlotItem;

    iget-object v0, p0, Lcom/dchoc/windows/WindowCrafting;->mSlotItemUpgrade:Lcom/dchoc/hud/HUDCraftingSlotItem;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCraftingSlotItem;->setBuyRemainingItems(Z)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowCrafting;->mSlotItemUpgrade:Lcom/dchoc/hud/HUDCraftingSlotItem;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCraftingSlotItem;->setHideBuyButton(Z)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowCrafting;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v1, p0, Lcom/dchoc/windows/WindowCrafting;->mSlotItemUpgrade:Lcom/dchoc/hud/HUDCraftingSlotItem;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowCrafting;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, v8}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    new-instance v1, Lcom/dchoc/hud/HUDCraftingSlot;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v2

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v3

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v4

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v0

    invoke-direct {v1, v2, v3, v4, v0}, Lcom/dchoc/hud/HUDCraftingSlot;-><init>(IIII)V

    iput-object v1, p0, Lcom/dchoc/windows/WindowCrafting;->mCraftingSlot1:Lcom/dchoc/hud/HUDCraftingSlot;

    iget-object v0, p0, Lcom/dchoc/windows/WindowCrafting;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v1, p0, Lcom/dchoc/windows/WindowCrafting;->mCraftingSlot1:Lcom/dchoc/hud/HUDCraftingSlot;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowCrafting;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, v9}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    new-instance v1, Lcom/dchoc/hud/HUDCraftingSlot;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v2

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v3

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v4

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v0

    invoke-direct {v1, v2, v3, v4, v0}, Lcom/dchoc/hud/HUDCraftingSlot;-><init>(IIII)V

    iput-object v1, p0, Lcom/dchoc/windows/WindowCrafting;->mCraftingSlot2:Lcom/dchoc/hud/HUDCraftingSlot;

    iget-object v0, p0, Lcom/dchoc/windows/WindowCrafting;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v1, p0, Lcom/dchoc/windows/WindowCrafting;->mCraftingSlot2:Lcom/dchoc/hud/HUDCraftingSlot;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/dchoc/windows/WindowCrafting;->mConstruction:Lcom/dchoc/idead/objects/ConstructionObject;

    return-void
.end method

.method private setUpgraded()Z
    .locals 8

    const/4 v7, 0x3

    const/4 v2, 0x1

    const/4 v3, 0x0

    iget-object v0, p0, Lcom/dchoc/windows/WindowCrafting;->mConstruction:Lcom/dchoc/idead/objects/ConstructionObject;

    invoke-virtual {v0}, Lcom/dchoc/idead/objects/ConstructionObject;->getItem()Lcom/dchoc/idead/items/Item;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/items/ConstructionItem;

    iget-object v1, p0, Lcom/dchoc/windows/WindowCrafting;->mConstruction:Lcom/dchoc/idead/objects/ConstructionObject;

    invoke-virtual {v1}, Lcom/dchoc/idead/objects/ConstructionObject;->getState()I

    move-result v4

    invoke-static {}, Lcom/dchoc/idead/tuner/Tuner;->getMissionToUnlockBuildingUpgrade()I

    move-result v1

    invoke-static {v1}, Lcom/dchoc/idead/missions/MissionManager;->getMission(I)Lcom/dchoc/idead/missions/Mission;

    move-result-object v5

    iget-object v6, p0, Lcom/dchoc/windows/WindowCrafting;->mTextLocked:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v5}, Lcom/dchoc/idead/missions/Mission;->isCompleted()Z

    move-result v1

    if-nez v1, :cond_0

    move v1, v2

    :goto_0
    invoke-virtual {v6, v1}, Lcom/dchoc/hud/HUDAutoTextField;->setVisible(Z)V

    iget-object v6, p0, Lcom/dchoc/windows/WindowCrafting;->mTextUpgrade:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v5}, Lcom/dchoc/idead/missions/Mission;->isCompleted()Z

    move-result v1

    if-eqz v1, :cond_1

    if-eq v4, v7, :cond_1

    invoke-virtual {v0}, Lcom/dchoc/idead/items/ConstructionItem;->isUpgradeable()Z

    move-result v1

    if-eqz v1, :cond_1

    move v1, v2

    :goto_1
    invoke-virtual {v6, v1}, Lcom/dchoc/hud/HUDAutoTextField;->setVisible(Z)V

    iget-object v6, p0, Lcom/dchoc/windows/WindowCrafting;->mButtonUpgrade:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v5}, Lcom/dchoc/idead/missions/Mission;->isCompleted()Z

    move-result v1

    if-eqz v1, :cond_2

    if-eq v4, v7, :cond_2

    invoke-virtual {v0}, Lcom/dchoc/idead/items/ConstructionItem;->isUpgradeable()Z

    move-result v1

    if-eqz v1, :cond_2

    move v1, v2

    :goto_2
    invoke-virtual {v6, v1}, Lcom/dchoc/hud/HUDButton;->setVisible(Z)V

    iget-object v6, p0, Lcom/dchoc/windows/WindowCrafting;->mSlotItemUpgrade:Lcom/dchoc/hud/HUDCraftingSlotItem;

    invoke-virtual {v5}, Lcom/dchoc/idead/missions/Mission;->isCompleted()Z

    move-result v1

    if-eqz v1, :cond_3

    if-eq v4, v7, :cond_3

    invoke-virtual {v0}, Lcom/dchoc/idead/items/ConstructionItem;->isUpgradeable()Z

    move-result v1

    if-eqz v1, :cond_3

    move v1, v2

    :goto_3
    invoke-virtual {v6, v1}, Lcom/dchoc/hud/HUDCraftingSlotItem;->setVisible(Z)V

    invoke-virtual {v5}, Lcom/dchoc/idead/missions/Mission;->isCompleted()Z

    move-result v1

    if-nez v1, :cond_4

    :goto_4
    return v2

    :cond_0
    move v1, v3

    goto :goto_0

    :cond_1
    move v1, v3

    goto :goto_1

    :cond_2
    move v1, v3

    goto :goto_2

    :cond_3
    move v1, v3

    goto :goto_3

    :cond_4
    iget-object v1, p0, Lcom/dchoc/windows/WindowCrafting;->mConstruction:Lcom/dchoc/idead/objects/ConstructionObject;

    invoke-virtual {v1}, Lcom/dchoc/idead/objects/ConstructionObject;->getState()I

    move-result v1

    if-eq v1, v7, :cond_5

    invoke-virtual {v0}, Lcom/dchoc/idead/items/ConstructionItem;->isUpgradeable()Z

    move-result v1

    if-nez v1, :cond_6

    :cond_5
    move v2, v3

    goto :goto_4

    :cond_6
    invoke-virtual {v0}, Lcom/dchoc/idead/items/ConstructionItem;->getUpgradeItems()[[I

    move-result-object v0

    aget-object v1, v0, v3

    aget v1, v1, v3

    invoke-static {v1}, Lcom/dchoc/idead/items/ItemManager;->getCollectible(I)Lcom/dchoc/idead/items/CollectibleItem;

    move-result-object v1

    iget-object v4, p0, Lcom/dchoc/windows/WindowCrafting;->mSlotItemUpgrade:Lcom/dchoc/hud/HUDCraftingSlotItem;

    aget-object v0, v0, v3

    aget v0, v0, v2

    invoke-virtual {v4, v1, v0}, Lcom/dchoc/hud/HUDCraftingSlotItem;->setValues(Lcom/dchoc/idead/items/Item;I)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowCrafting;->mButtonUpgrade:Lcom/dchoc/hud/HUDButton;

    iget-object v1, p0, Lcom/dchoc/windows/WindowCrafting;->mSlotItemUpgrade:Lcom/dchoc/hud/HUDCraftingSlotItem;

    invoke-virtual {v1}, Lcom/dchoc/hud/HUDCraftingSlotItem;->isValueReached()Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDButton;->setEnabled(Z)V

    goto :goto_4
.end method

.method private upgrade()V
    .locals 7

    const/16 v6, 0x9e0

    const/4 v5, 0x1

    const/4 v4, 0x0

    iget-object v0, p0, Lcom/dchoc/windows/WindowCrafting;->mConstruction:Lcom/dchoc/idead/objects/ConstructionObject;

    invoke-virtual {v0}, Lcom/dchoc/idead/objects/ConstructionObject;->getItem()Lcom/dchoc/idead/items/Item;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/items/ConstructionItem;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/ConstructionItem;->getUpgradeItems()[[I

    move-result-object v1

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getInventory()Lcom/dchoc/idead/player/Inventory;

    move-result-object v2

    aget-object v3, v1, v4

    aget v3, v3, v4

    invoke-static {v3}, Lcom/dchoc/idead/items/ItemManager;->getCollectible(I)Lcom/dchoc/idead/items/CollectibleItem;

    move-result-object v3

    aget-object v1, v1, v4

    aget v1, v1, v5

    invoke-virtual {v2, v3, v1}, Lcom/dchoc/idead/player/Inventory;->removeItem(Lcom/dchoc/idead/items/Item;I)V

    iget-object v1, p0, Lcom/dchoc/windows/WindowCrafting;->mConstruction:Lcom/dchoc/idead/objects/ConstructionObject;

    const/4 v2, 0x3

    invoke-virtual {v1, v2}, Lcom/dchoc/idead/objects/ConstructionObject;->changeState(I)V

    invoke-virtual {v0}, Lcom/dchoc/idead/items/ConstructionItem;->getID()I

    move-result v0

    invoke-static {v6, v0, v5}, Lcom/dchoc/idead/missions/MissionManager;->updateCounter(III)V

    const/16 v0, 0x50

    invoke-static {v6, v0, v5}, Lcom/dchoc/idead/missions/MissionManager;->updateCounter(III)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowCrafting;->mConstruction:Lcom/dchoc/idead/objects/ConstructionObject;

    invoke-virtual {p0, v0}, Lcom/dchoc/windows/WindowCrafting;->setConstruction(Lcom/dchoc/idead/objects/ConstructionObject;)V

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
    invoke-direct {p0}, Lcom/dchoc/windows/WindowCrafting;->upgrade()V

    goto :goto_0

    :pswitch_3
    iget-object v0, p0, Lcom/dchoc/windows/WindowCrafting;->mButtonUpgrade:Lcom/dchoc/hud/HUDButton;

    iget-object v1, p0, Lcom/dchoc/windows/WindowCrafting;->mSlotItemUpgrade:Lcom/dchoc/hud/HUDCraftingSlotItem;

    invoke-virtual {v1}, Lcom/dchoc/hud/HUDCraftingSlotItem;->isValueReached()Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDButton;->setEnabled(Z)V

    goto :goto_0

    :pswitch_data_0
    .packed-switch -0x1
        :pswitch_3
        :pswitch_0
        :pswitch_1
        :pswitch_2
    .end packed-switch
.end method

.method public setConstruction(Lcom/dchoc/idead/objects/ConstructionObject;)V
    .locals 7

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v2, 0x1

    if-nez p1, :cond_0

    :goto_0
    return-void

    :cond_0
    iput-object p1, p0, Lcom/dchoc/windows/WindowCrafting;->mConstruction:Lcom/dchoc/idead/objects/ConstructionObject;

    invoke-virtual {p1}, Lcom/dchoc/idead/objects/ConstructionObject;->getItem()Lcom/dchoc/idead/items/Item;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/items/ConstructionItem;

    iget-object v1, p0, Lcom/dchoc/windows/WindowCrafting;->mTextTitle:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/ConstructionItem;->getTitle()I

    move-result v5

    const/4 v6, 0x5

    invoke-static {v6}, Lcom/dchoc/DCiDead;->getFont(I)Lcom/dchoc/imagefont/ImageFont;

    move-result-object v6

    invoke-virtual {v1, v5, v6}, Lcom/dchoc/hud/HUDAutoTextField;->setText(ILcom/dchoc/imagefont/ImageFont;)V

    invoke-direct {p0}, Lcom/dchoc/windows/WindowCrafting;->setUpgraded()Z

    move-result v1

    if-nez v1, :cond_1

    move v1, v2

    :goto_1
    invoke-virtual {v0}, Lcom/dchoc/idead/items/ConstructionItem;->getCraftingItems()[I

    move-result-object v5

    if-eqz v5, :cond_2

    array-length v0, v5

    if-lez v0, :cond_2

    aget v0, v5, v3

    invoke-static {v0}, Lcom/dchoc/idead/items/ItemManager;->getCrafting(I)Lcom/dchoc/idead/items/CraftingItem;

    move-result-object v0

    move-object v3, v0

    :goto_2
    if-eqz v5, :cond_3

    array-length v0, v5

    if-le v0, v2, :cond_3

    aget v0, v5, v2

    invoke-static {v0}, Lcom/dchoc/idead/items/ItemManager;->getCrafting(I)Lcom/dchoc/idead/items/CraftingItem;

    move-result-object v0

    :goto_3
    if-eqz v1, :cond_4

    :goto_4
    invoke-virtual {p0, v3, v0}, Lcom/dchoc/windows/WindowCrafting;->setCraftables(Lcom/dchoc/idead/items/CraftingItem;Lcom/dchoc/idead/items/CraftingItem;)V

    goto :goto_0

    :cond_1
    move v1, v3

    goto :goto_1

    :cond_2
    move-object v3, v4

    goto :goto_2

    :cond_3
    move-object v0, v4

    goto :goto_3

    :cond_4
    move-object v0, v4

    goto :goto_4
.end method

.method public setCraftables(Lcom/dchoc/idead/items/CraftingItem;Lcom/dchoc/idead/items/CraftingItem;)V
    .locals 4

    const/4 v1, 0x1

    const/4 v2, 0x0

    iget-object v3, p0, Lcom/dchoc/windows/WindowCrafting;->mCraftingSlot1:Lcom/dchoc/hud/HUDCraftingSlot;

    if-eqz p1, :cond_0

    move v0, v1

    :goto_0
    invoke-virtual {v3, v0}, Lcom/dchoc/hud/HUDCraftingSlot;->setVisible(Z)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowCrafting;->mCraftingSlot2:Lcom/dchoc/hud/HUDCraftingSlot;

    if-eqz p2, :cond_1

    :goto_1
    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCraftingSlot;->setVisible(Z)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowCrafting;->mCraftingSlot1:Lcom/dchoc/hud/HUDCraftingSlot;

    invoke-virtual {v0, p1}, Lcom/dchoc/hud/HUDCraftingSlot;->setCraftable(Lcom/dchoc/idead/items/CraftingItem;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowCrafting;->mCraftingSlot2:Lcom/dchoc/hud/HUDCraftingSlot;

    invoke-virtual {v0, p2}, Lcom/dchoc/hud/HUDCraftingSlot;->setCraftable(Lcom/dchoc/idead/items/CraftingItem;)V

    return-void

    :cond_0
    move v0, v2

    goto :goto_0

    :cond_1
    move v1, v2

    goto :goto_1
.end method
