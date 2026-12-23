.class public Lcom/dchoc/hud/HUDTargetSlotItem;
.super Lcom/dchoc/hud/HUDObject;


# static fields
.field public static final BUTTON_BUY_ITEM:I = -0x1

.field public static final COLLISION_BACKGROUND:I = 0x0

.field public static final COLLISION_BUY:I = 0x3

.field public static final COLLISION_ICON:I = 0x1

.field public static final COLLISION_TARGET:I = 0x2


# instance fields
.field protected mButtonBuy:Lcom/dchoc/hud/HUDButton;

.field protected mBuyRemainingItems:Z

.field protected mCollection:Lcom/dchoc/hud/HUDCollection;

.field protected mCount:I

.field protected mHideBuyButton:Z

.field protected mImageIcon:Lcom/dchoc/hud/HUDImage;

.field protected mItem:Lcom/dchoc/idead/items/Item;

.field protected mLayout:Lcom/dchoc/spriteobject/SpriteObject;

.field protected mSlotBackground:Lcom/dchoc/hud/SlotBackground;

.field protected mTarget:I

.field protected mTargetCount:Lcom/dchoc/hud/HUDTarget;


# direct methods
.method public constructor <init>(IIIZ)V
    .locals 8

    const/4 v7, 0x0

    const/4 v6, 0x3

    const/4 v5, -0x1

    const/4 v4, 0x0

    invoke-direct {p0, v5}, Lcom/dchoc/hud/HUDObject;-><init>(B)V

    invoke-virtual {p0, p1, p2}, Lcom/dchoc/hud/HUDTargetSlotItem;->setPosition(II)V

    invoke-static {p3}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/hud/HUDTargetSlotItem;->mLayout:Lcom/dchoc/spriteobject/SpriteObject;

    iget-object v0, p0, Lcom/dchoc/hud/HUDTargetSlotItem;->mLayout:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, v4}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    new-instance v0, Lcom/dchoc/hud/HUDCollection;

    invoke-direct {v0}, Lcom/dchoc/hud/HUDCollection;-><init>()V

    iput-object v0, p0, Lcom/dchoc/hud/HUDTargetSlotItem;->mCollection:Lcom/dchoc/hud/HUDCollection;

    iget-object v0, p0, Lcom/dchoc/hud/HUDTargetSlotItem;->mCollection:Lcom/dchoc/hud/HUDCollection;

    invoke-virtual {v0, p0}, Lcom/dchoc/hud/HUDCollection;->setParent(Lcom/dchoc/hud/HUDObject;)V

    new-instance v0, Lcom/dchoc/hud/SlotBackground;

    iget-object v1, p0, Lcom/dchoc/hud/HUDTargetSlotItem;->mLayout:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v1, v4}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/dchoc/hud/SlotBackground;-><init>(Lcom/dchoc/spriteobject/CollisionBox;)V

    iput-object v0, p0, Lcom/dchoc/hud/HUDTargetSlotItem;->mSlotBackground:Lcom/dchoc/hud/SlotBackground;

    iget-object v0, p0, Lcom/dchoc/hud/HUDTargetSlotItem;->mCollection:Lcom/dchoc/hud/HUDCollection;

    iget-object v1, p0, Lcom/dchoc/hud/HUDTargetSlotItem;->mSlotBackground:Lcom/dchoc/hud/SlotBackground;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDTargetSlotItem;->mLayout:Lcom/dchoc/spriteobject/SpriteObject;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    new-instance v1, Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v2

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v3

    shr-int/lit8 v3, v3, 0x1

    add-int/2addr v2, v3

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v3

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v0

    shr-int/lit8 v0, v0, 0x1

    add-int/2addr v0, v3

    invoke-direct {v1, v7, v2, v0, v4}, Lcom/dchoc/hud/HUDImage;-><init>(Lcom/dchoc/spriteobject/SpriteObject;IIZ)V

    iput-object v1, p0, Lcom/dchoc/hud/HUDTargetSlotItem;->mImageIcon:Lcom/dchoc/hud/HUDImage;

    iget-object v0, p0, Lcom/dchoc/hud/HUDTargetSlotItem;->mCollection:Lcom/dchoc/hud/HUDCollection;

    iget-object v1, p0, Lcom/dchoc/hud/HUDTargetSlotItem;->mImageIcon:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDTargetSlotItem;->mLayout:Lcom/dchoc/spriteobject/SpriteObject;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    if-eqz p4, :cond_0

    new-instance v1, Lcom/dchoc/hud/HUDTarget;

    const v2, 0x138ee

    const v3, 0x13a67

    invoke-direct {v1, v2, v3}, Lcom/dchoc/hud/HUDTarget;-><init>(II)V

    iput-object v1, p0, Lcom/dchoc/hud/HUDTargetSlotItem;->mTargetCount:Lcom/dchoc/hud/HUDTarget;

    :goto_0
    iget-object v1, p0, Lcom/dchoc/hud/HUDTargetSlotItem;->mTargetCount:Lcom/dchoc/hud/HUDTarget;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v2

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v3

    shr-int/lit8 v3, v3, 0x1

    add-int/2addr v2, v3

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v3

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v0

    shr-int/lit8 v0, v0, 0x1

    add-int/2addr v0, v3

    invoke-virtual {v1, v2, v0}, Lcom/dchoc/hud/HUDTarget;->setPosition(II)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDTargetSlotItem;->mTargetCount:Lcom/dchoc/hud/HUDTarget;

    invoke-virtual {v0, v6}, Lcom/dchoc/hud/HUDTarget;->setCenterType(B)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDTargetSlotItem;->mCollection:Lcom/dchoc/hud/HUDCollection;

    iget-object v1, p0, Lcom/dchoc/hud/HUDTargetSlotItem;->mTargetCount:Lcom/dchoc/hud/HUDTarget;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDTargetSlotItem;->mLayout:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, v6}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    new-instance v1, Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v2

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v0

    const v3, 0x10532

    invoke-direct {v1, v5, v2, v0, v3}, Lcom/dchoc/hud/HUDButton;-><init>(IIII)V

    iput-object v1, p0, Lcom/dchoc/hud/HUDTargetSlotItem;->mButtonBuy:Lcom/dchoc/hud/HUDButton;

    iget-object v0, p0, Lcom/dchoc/hud/HUDTargetSlotItem;->mCollection:Lcom/dchoc/hud/HUDCollection;

    iget-object v1, p0, Lcom/dchoc/hud/HUDTargetSlotItem;->mButtonBuy:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iput-boolean v4, p0, Lcom/dchoc/hud/HUDTargetSlotItem;->mHideBuyButton:Z

    iput-boolean v4, p0, Lcom/dchoc/hud/HUDTargetSlotItem;->mBuyRemainingItems:Z

    iput-object v7, p0, Lcom/dchoc/hud/HUDTargetSlotItem;->mItem:Lcom/dchoc/idead/items/Item;

    iput v4, p0, Lcom/dchoc/hud/HUDTargetSlotItem;->mTarget:I

    iput v4, p0, Lcom/dchoc/hud/HUDTargetSlotItem;->mCount:I

    return-void

    :cond_0
    new-instance v1, Lcom/dchoc/hud/HUDTarget;

    const/4 v2, 0x4

    invoke-direct {v1, v2}, Lcom/dchoc/hud/HUDTarget;-><init>(I)V

    iput-object v1, p0, Lcom/dchoc/hud/HUDTargetSlotItem;->mTargetCount:Lcom/dchoc/hud/HUDTarget;

    goto :goto_0
.end method


# virtual methods
.method public callback(I)V
    .locals 2

    const/4 v0, -0x1

    if-ne p1, v0, :cond_0

    iget-boolean v0, p0, Lcom/dchoc/hud/HUDTargetSlotItem;->mBuyRemainingItems:Z

    if-eqz v0, :cond_1

    iget v0, p0, Lcom/dchoc/hud/HUDTargetSlotItem;->mTarget:I

    iget v1, p0, Lcom/dchoc/hud/HUDTargetSlotItem;->mCount:I

    sub-int/2addr v0, v1

    :goto_0
    iget-object v1, p0, Lcom/dchoc/hud/HUDTargetSlotItem;->mItem:Lcom/dchoc/idead/items/Item;

    invoke-static {v1, v0}, Lcom/dchoc/idead/player/PlayerProfile;->buyItem(Lcom/dchoc/idead/items/Item;I)Lcom/dchoc/idead/player/InventoryItem;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/hud/HUDTargetSlotItem;->mItem:Lcom/dchoc/idead/items/Item;

    iget v1, p0, Lcom/dchoc/hud/HUDTargetSlotItem;->mTarget:I

    invoke-virtual {p0, v0, v1}, Lcom/dchoc/hud/HUDTargetSlotItem;->setValues(Lcom/dchoc/idead/items/Item;I)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDTargetSlotItem;->mParent:Lcom/dchoc/hud/HUDObject;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/hud/HUDTargetSlotItem;->mParent:Lcom/dchoc/hud/HUDObject;

    invoke-virtual {v0, p1}, Lcom/dchoc/hud/HUDObject;->callback(I)V

    :cond_0
    return-void

    :cond_1
    const/4 v0, 0x1

    goto :goto_0
.end method

.method public draw()V
    .locals 1

    invoke-virtual {p0}, Lcom/dchoc/hud/HUDTargetSlotItem;->isVisible()Z

    move-result v0

    if-nez v0, :cond_0

    :goto_0
    return-void

    :cond_0
    iget-object v0, p0, Lcom/dchoc/hud/HUDTargetSlotItem;->mCollection:Lcom/dchoc/hud/HUDCollection;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDCollection;->draw()V

    goto :goto_0
.end method

.method public isValueReached()Z
    .locals 2

    iget v0, p0, Lcom/dchoc/hud/HUDTargetSlotItem;->mCount:I

    iget v1, p0, Lcom/dchoc/hud/HUDTargetSlotItem;->mTarget:I

    if-lt v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public logicUpdate(I)V
    .locals 1

    iget-object v0, p0, Lcom/dchoc/hud/HUDTargetSlotItem;->mCollection:Lcom/dchoc/hud/HUDCollection;

    invoke-virtual {v0, p1}, Lcom/dchoc/hud/HUDCollection;->logicUpdate(I)V

    return-void
.end method

.method public pointerEvent(Lcom/dchoc/idead/touch/TouchEvent;)V
    .locals 1

    iget-object v0, p0, Lcom/dchoc/hud/HUDTargetSlotItem;->mCollection:Lcom/dchoc/hud/HUDCollection;

    invoke-virtual {v0, p1}, Lcom/dchoc/hud/HUDCollection;->pointerEvent(Lcom/dchoc/idead/touch/TouchEvent;)V

    return-void
.end method

.method public setBuyRemainingItems(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/dchoc/hud/HUDTargetSlotItem;->mBuyRemainingItems:Z

    return-void
.end method

.method public setHideBuyButton(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/dchoc/hud/HUDTargetSlotItem;->mHideBuyButton:Z

    return-void
.end method

.method public setSlotBackgroundVisible(Z)V
    .locals 1

    iget-object v0, p0, Lcom/dchoc/hud/HUDTargetSlotItem;->mSlotBackground:Lcom/dchoc/hud/SlotBackground;

    invoke-virtual {v0, p1}, Lcom/dchoc/hud/SlotBackground;->setVisible(Z)V

    return-void
.end method

.method public setValues(Lcom/dchoc/idead/items/Item;I)V
    .locals 4

    const/4 v1, 0x1

    if-nez p1, :cond_0

    :goto_0
    return-void

    :cond_0
    iput-object p1, p0, Lcom/dchoc/hud/HUDTargetSlotItem;->mItem:Lcom/dchoc/idead/items/Item;

    iput p2, p0, Lcom/dchoc/hud/HUDTargetSlotItem;->mTarget:I

    iget-object v0, p0, Lcom/dchoc/hud/HUDTargetSlotItem;->mImageIcon:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {p1}, Lcom/dchoc/idead/items/Item;->getIconAnimation()Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDImage;->setImage(Lcom/dchoc/spriteobject/SpriteObject;)V

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getInventory()Lcom/dchoc/idead/player/Inventory;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/dchoc/idead/player/Inventory;->getItemCount(Lcom/dchoc/idead/items/Item;)I

    move-result v0

    iput v0, p0, Lcom/dchoc/hud/HUDTargetSlotItem;->mCount:I

    iget-object v0, p0, Lcom/dchoc/hud/HUDTargetSlotItem;->mTargetCount:Lcom/dchoc/hud/HUDTarget;

    iget v2, p0, Lcom/dchoc/hud/HUDTargetSlotItem;->mCount:I

    iget v3, p0, Lcom/dchoc/hud/HUDTargetSlotItem;->mTarget:I

    invoke-virtual {v0, v2, v3}, Lcom/dchoc/hud/HUDTarget;->setValues(II)V

    iget-object v2, p0, Lcom/dchoc/hud/HUDTargetSlotItem;->mButtonBuy:Lcom/dchoc/hud/HUDButton;

    iget-boolean v0, p0, Lcom/dchoc/hud/HUDTargetSlotItem;->mHideBuyButton:Z

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/dchoc/hud/HUDTargetSlotItem;->mHideBuyButton:Z

    if-eqz v0, :cond_3

    iget v0, p0, Lcom/dchoc/hud/HUDTargetSlotItem;->mCount:I

    iget v3, p0, Lcom/dchoc/hud/HUDTargetSlotItem;->mTarget:I

    if-ge v0, v3, :cond_3

    :cond_1
    move v0, v1

    :goto_1
    invoke-virtual {v2, v0}, Lcom/dchoc/hud/HUDButton;->setVisible(Z)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDTargetSlotItem;->mButtonBuy:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {p1}, Lcom/dchoc/idead/items/Item;->getPrice()I

    move-result v2

    iget-boolean v3, p0, Lcom/dchoc/hud/HUDTargetSlotItem;->mBuyRemainingItems:Z

    if-eqz v3, :cond_2

    iget v1, p0, Lcom/dchoc/hud/HUDTargetSlotItem;->mTarget:I

    iget v3, p0, Lcom/dchoc/hud/HUDTargetSlotItem;->mCount:I

    sub-int/2addr v1, v3

    :cond_2
    mul-int/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDButton;->setText(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/dchoc/idead/items/Item;->getCurrency()I

    move-result v0

    const/16 v1, 0x9

    if-ne v0, v1, :cond_4

    iget-object v0, p0, Lcom/dchoc/hud/HUDTargetSlotItem;->mButtonBuy:Lcom/dchoc/hud/HUDButton;

    const v1, 0x1049f

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDButton;->setIcon(I)V

    goto :goto_0

    :cond_3
    const/4 v0, 0x0

    goto :goto_1

    :cond_4
    iget-object v0, p0, Lcom/dchoc/hud/HUDTargetSlotItem;->mButtonBuy:Lcom/dchoc/hud/HUDButton;

    const v1, 0x104a3

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDButton;->setIcon(I)V

    goto :goto_0
.end method
