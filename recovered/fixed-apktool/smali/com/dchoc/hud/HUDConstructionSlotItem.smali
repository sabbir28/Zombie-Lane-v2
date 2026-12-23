.class public Lcom/dchoc/hud/HUDConstructionSlotItem;
.super Lcom/dchoc/hud/HUDTargetSlotItem;


# static fields
.field public static final COLLISION_TITLE:I = 0x4


# instance fields
.field private mTextTitle:Lcom/dchoc/hud/HUDAutoTextField;


# direct methods
.method public constructor <init>(II)V
    .locals 6

    const/4 v5, 0x1

    const v0, 0x139d9

    invoke-direct {p0, p1, p2, v0, v5}, Lcom/dchoc/hud/HUDTargetSlotItem;-><init>(IIIZ)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDConstructionSlotItem;->mLayout:Lcom/dchoc/spriteobject/SpriteObject;

    const/4 v1, 0x4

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

    iput-object v1, p0, Lcom/dchoc/hud/HUDConstructionSlotItem;->mTextTitle:Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v0, p0, Lcom/dchoc/hud/HUDConstructionSlotItem;->mTextTitle:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v5}, Lcom/dchoc/hud/HUDAutoTextField;->setSplitUsingWidth(Z)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDConstructionSlotItem;->mTextTitle:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v5}, Lcom/dchoc/hud/HUDAutoTextField;->setScaleToFit(Z)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDConstructionSlotItem;->mTextTitle:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v5, v5}, Lcom/dchoc/hud/HUDAutoTextField;->setCentered(ZZ)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDConstructionSlotItem;->mCollection:Lcom/dchoc/hud/HUDCollection;

    iget-object v1, p0, Lcom/dchoc/hud/HUDConstructionSlotItem;->mTextTitle:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    invoke-virtual {p0, v5}, Lcom/dchoc/hud/HUDConstructionSlotItem;->setBuyRemainingItems(Z)V

    invoke-virtual {p0, v5}, Lcom/dchoc/hud/HUDConstructionSlotItem;->setHideBuyButton(Z)V

    return-void
.end method


# virtual methods
.method public setValues(Lcom/dchoc/idead/items/Item;I)V
    .locals 3

    invoke-super {p0, p1, p2}, Lcom/dchoc/hud/HUDTargetSlotItem;->setValues(Lcom/dchoc/idead/items/Item;I)V

    if-nez p1, :cond_0

    :goto_0
    return-void

    :cond_0
    iget-object v0, p0, Lcom/dchoc/hud/HUDConstructionSlotItem;->mTextTitle:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {p1}, Lcom/dchoc/idead/items/Item;->getTitle()I

    move-result v1

    const/4 v2, 0x2

    invoke-static {v2}, Lcom/dchoc/DCiDead;->getFont(I)Lcom/dchoc/imagefont/ImageFont;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/hud/HUDAutoTextField;->setText(ILcom/dchoc/imagefont/ImageFont;)V

    goto :goto_0
.end method
