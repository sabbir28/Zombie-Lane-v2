.class public Lcom/dchoc/hud/HUDCraftingCreates;
.super Lcom/dchoc/hud/HUDCraftingSlotItem;


# static fields
.field private static final COLLISION_CRAFT_BUTTON:I = 0x4

.field private static smReplace:[Ljava/lang/String;


# instance fields
.field private mTextDescription:Lcom/dchoc/hud/HUDAutoTextField;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/String;

    sput-object v0, Lcom/dchoc/hud/HUDCraftingCreates;->smReplace:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(II)V
    .locals 6

    const/4 v5, 0x1

    invoke-direct {p0, p1, p2}, Lcom/dchoc/hud/HUDCraftingSlotItem;-><init>(II)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDCraftingCreates;->mLayout:Lcom/dchoc/spriteobject/SpriteObject;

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

    iput-object v1, p0, Lcom/dchoc/hud/HUDCraftingCreates;->mTextDescription:Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v0, p0, Lcom/dchoc/hud/HUDCraftingCreates;->mTextDescription:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v5, v5}, Lcom/dchoc/hud/HUDAutoTextField;->setCentered(ZZ)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDCraftingCreates;->mCollection:Lcom/dchoc/hud/HUDCollection;

    iget-object v1, p0, Lcom/dchoc/hud/HUDCraftingCreates;->mTextDescription:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDCraftingCreates;->mButtonBuy:Lcom/dchoc/hud/HUDButton;

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDButton;->changeStyle(I)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDCraftingCreates;->mButtonBuy:Lcom/dchoc/hud/HUDButton;

    iget-object v1, p0, Lcom/dchoc/hud/HUDCraftingCreates;->mLayout:Lcom/dchoc/spriteobject/SpriteObject;

    const/4 v2, 0x4

    invoke-virtual {v1, v2}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDButton;->setPosition(Lcom/dchoc/spriteobject/CollisionBox;)V

    return-void
.end method


# virtual methods
.method public callback(I)V
    .locals 2

    const/4 v0, -0x1

    if-ne p1, v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/hud/HUDCraftingCreates;->mParent:Lcom/dchoc/hud/HUDObject;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/hud/HUDCraftingCreates;->mParent:Lcom/dchoc/hud/HUDObject;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDObject;->callback(I)V

    :cond_0
    return-void
.end method

.method public enableCrafting(Z)V
    .locals 1

    iget-object v0, p0, Lcom/dchoc/hud/HUDCraftingCreates;->mButtonBuy:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v0, p1}, Lcom/dchoc/hud/HUDButton;->setEnabled(Z)V

    return-void
.end method

.method public setValues(Lcom/dchoc/idead/items/Item;I)V
    .locals 4

    const/4 v3, 0x0

    if-nez p1, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    iput-object p1, p0, Lcom/dchoc/hud/HUDCraftingCreates;->mItem:Lcom/dchoc/idead/items/Item;

    iput p2, p0, Lcom/dchoc/hud/HUDCraftingCreates;->mTarget:I

    iget-object v0, p0, Lcom/dchoc/hud/HUDCraftingCreates;->mImageIcon:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {p1}, Lcom/dchoc/idead/items/Item;->getIconAnimation()Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDImage;->setImage(Lcom/dchoc/spriteobject/SpriteObject;)V

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getInventory()Lcom/dchoc/idead/player/Inventory;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/dchoc/idead/player/Inventory;->getItemCount(Lcom/dchoc/idead/items/Item;)I

    move-result v0

    iput v0, p0, Lcom/dchoc/hud/HUDCraftingCreates;->mCount:I

    iget-object v0, p0, Lcom/dchoc/hud/HUDCraftingCreates;->mTargetCount:Lcom/dchoc/hud/HUDTarget;

    invoke-virtual {v0, v3}, Lcom/dchoc/hud/HUDTarget;->setVisible(Z)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDCraftingCreates;->mButtonBuy:Lcom/dchoc/hud/HUDButton;

    const/16 v1, 0x81d

    invoke-static {v1}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDButton;->setText(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/dchoc/idead/items/Item;->getType()I

    move-result v0

    const/16 v1, 0x773

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/dchoc/hud/HUDCraftingCreates;->mItem:Lcom/dchoc/idead/items/Item;

    check-cast v0, Lcom/dchoc/idead/items/WeaponItem;

    sget-object v1, Lcom/dchoc/hud/HUDCraftingCreates;->smReplace:[Ljava/lang/String;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/WeaponItem;->getDamage()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v1, v3

    sget-object v1, Lcom/dchoc/hud/HUDCraftingCreates;->smReplace:[Ljava/lang/String;

    const/4 v2, 0x1

    invoke-virtual {v0}, Lcom/dchoc/idead/items/WeaponItem;->getMaxAmmo()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    aput-object v0, v1, v2

    const/16 v0, 0x942

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lcom/dchoc/hud/HUDCraftingCreates;->smReplace:[Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/dchoc/toolkit/Toolkit;->replaceParameters(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/dchoc/hud/HUDCraftingCreates;->mTextDescription:Lcom/dchoc/hud/HUDAutoTextField;

    const/4 v2, 0x4

    invoke-static {v2}, Lcom/dchoc/DCiDead;->getFont(I)Lcom/dchoc/imagefont/ImageFont;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Lcom/dchoc/hud/HUDAutoTextField;->setText(Ljava/lang/String;Lcom/dchoc/imagefont/ImageFont;)V

    goto :goto_0
.end method
