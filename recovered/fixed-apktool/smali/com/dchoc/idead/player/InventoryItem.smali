.class public Lcom/dchoc/idead/player/InventoryItem;
.super Ljava/lang/Object;


# instance fields
.field private mAmount:I

.field private mItem:Lcom/dchoc/idead/items/Item;


# direct methods
.method public constructor <init>(Lcom/dchoc/idead/items/Item;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dchoc/idead/player/InventoryItem;->mItem:Lcom/dchoc/idead/items/Item;

    iput p2, p0, Lcom/dchoc/idead/player/InventoryItem;->mAmount:I

    return-void
.end method


# virtual methods
.method public decreaseAmount(I)V
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/player/InventoryItem;->mAmount:I

    sub-int/2addr v0, p1

    iput v0, p0, Lcom/dchoc/idead/player/InventoryItem;->mAmount:I

    iget v0, p0, Lcom/dchoc/idead/player/InventoryItem;->mAmount:I

    if-gez v0, :cond_0

    const/4 v0, 0x0

    iput v0, p0, Lcom/dchoc/idead/player/InventoryItem;->mAmount:I

    :cond_0
    return-void
.end method

.method public getAmount()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/player/InventoryItem;->mAmount:I

    return v0
.end method

.method public getID()I
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/player/InventoryItem;->mItem:Lcom/dchoc/idead/items/Item;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/Item;->getID()I

    move-result v0

    return v0
.end method

.method public getItem()Lcom/dchoc/idead/items/Item;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/player/InventoryItem;->mItem:Lcom/dchoc/idead/items/Item;

    return-object v0
.end method

.method public getSubType()I
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/player/InventoryItem;->mItem:Lcom/dchoc/idead/items/Item;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/Item;->getSubType()I

    move-result v0

    return v0
.end method

.method public getType()I
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/player/InventoryItem;->mItem:Lcom/dchoc/idead/items/Item;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/Item;->getType()I

    move-result v0

    return v0
.end method

.method public increaseAmount(I)V
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/player/InventoryItem;->mAmount:I

    add-int/2addr v0, p1

    iput v0, p0, Lcom/dchoc/idead/player/InventoryItem;->mAmount:I

    return-void
.end method

.method public isUsable()Z
    .locals 4

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-virtual {p0}, Lcom/dchoc/idead/player/InventoryItem;->isWeapon()Z

    move-result v0

    if-nez v0, :cond_1

    iget v0, p0, Lcom/dchoc/idead/player/InventoryItem;->mAmount:I

    if-lez v0, :cond_0

    move v0, v1

    :goto_0
    return v0

    :cond_0
    move v0, v2

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/dchoc/idead/player/InventoryItem;->mItem:Lcom/dchoc/idead/items/Item;

    check-cast v0, Lcom/dchoc/idead/items/WeaponItem;

    iget v3, p0, Lcom/dchoc/idead/player/InventoryItem;->mAmount:I

    if-gtz v3, :cond_2

    invoke-virtual {v0}, Lcom/dchoc/idead/items/WeaponItem;->getAmmoUsage()I

    move-result v0

    if-nez v0, :cond_3

    :cond_2
    move v2, v1

    :cond_3
    move v0, v2

    goto :goto_0
.end method

.method public isUsingAmmo()Z
    .locals 2

    const/4 v1, 0x0

    invoke-virtual {p0}, Lcom/dchoc/idead/player/InventoryItem;->isWeapon()Z

    move-result v0

    if-nez v0, :cond_0

    :goto_0
    return v1

    :cond_0
    iget-object v0, p0, Lcom/dchoc/idead/player/InventoryItem;->mItem:Lcom/dchoc/idead/items/Item;

    check-cast v0, Lcom/dchoc/idead/items/WeaponItem;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/WeaponItem;->getAmmoUsage()I

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    :goto_1
    move v1, v0

    goto :goto_0

    :cond_1
    move v0, v1

    goto :goto_1
.end method

.method public isWeapon()Z
    .locals 2

    iget-object v0, p0, Lcom/dchoc/idead/player/InventoryItem;->mItem:Lcom/dchoc/idead/items/Item;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/Item;->getType()I

    move-result v0

    const/16 v1, 0x773

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public setAmount(I)V
    .locals 0

    iput p1, p0, Lcom/dchoc/idead/player/InventoryItem;->mAmount:I

    return-void
.end method
