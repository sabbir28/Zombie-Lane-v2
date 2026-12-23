.class public final Lcom/dchoc/hud/HUDSlot;
.super Lcom/dchoc/hud/HUDObject;


# static fields
.field private static final EMPTY_STRING:Ljava/lang/String; = ""

.field private static final LETTER_X:Ljava/lang/String; = "x"

.field public static cashfortumo:Z

.field public static coinfortumo:Z

.field public static fortumoButtonPressed:Z

.field public static googleButtonPressed:Z

.field public static paypalButtonPressed:Z

.field private static smSlotForAvatarItem:Lcom/dchoc/spriteobject/SpriteObject;

.field private static smSlotForItem:Lcom/dchoc/spriteobject/SpriteObject;


# instance fields
.field private adsAvailable:Z

.field private mAdditionalIcon:Lcom/dchoc/hud/HUDImage;

.field private mAmountLabel:Lcom/dchoc/hud/HUDAutoTextField;

.field private mBackground:Lcom/dchoc/hud/SlotBackground;

.field private mButton:Lcom/dchoc/hud/HUDButton;

.field private mDescription:Lcom/dchoc/hud/HUDAutoTextField;

.field private mDisableButton:Z

.field private mDisableDescription:Z

.field private mEquippedLabel:Lcom/dchoc/hud/HUDAutoTextField;

.field private mExternalButton:Z

.field private mInAppEvent:Lcom/dchoc/idead/tracking/BuyCurrencyEvent;

.field private mInAppProduct:Lcom/dchoc/toolkit/Product;

.field private mInventoryItem:Lcom/dchoc/idead/player/InventoryItem;

.field private mItem:Lcom/dchoc/idead/items/Item;

.field private mItemIcon:Lcom/dchoc/hud/HUDImage;

.field private mObjects:[Lcom/dchoc/hud/HUDObject;

.field private mSaleIcon:Lcom/dchoc/hud/HUDImage;

.field private mSlotCollisions:Lcom/dchoc/spriteobject/SpriteObject;

.field private mSoundId:I

.field private mStrikeOutIcon:Lcom/dchoc/hud/HUDImage;

.field private mTitle:Lcom/dchoc/hud/HUDAutoTextField;

.field private mUnlockLabel:Lcom/dchoc/hud/HUDAutoTextField;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const/4 v1, 0x0

    sget-boolean v0, Lcom/dchoc/toolkit/Statics;->USE_ONLY_GOOGLE_IN_APP_PURCHASE:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    sput-boolean v0, Lcom/dchoc/hud/HUDSlot;->googleButtonPressed:Z

    sput-boolean v1, Lcom/dchoc/hud/HUDSlot;->paypalButtonPressed:Z

    sput-boolean v1, Lcom/dchoc/hud/HUDSlot;->fortumoButtonPressed:Z

    sput-boolean v1, Lcom/dchoc/hud/HUDSlot;->cashfortumo:Z

    sput-boolean v1, Lcom/dchoc/hud/HUDSlot;->coinfortumo:Z

    return-void

    :cond_0
    move v0, v1

    goto :goto_0
.end method

.method public constructor <init>()V
    .locals 1

    const/16 v0, 0xc

    invoke-direct {p0, v0}, Lcom/dchoc/hud/HUDObject;-><init>(B)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/Object;Lcom/dchoc/hud/HUDObject;)V
    .locals 1

    const/16 v0, 0xc

    invoke-direct {p0, v0}, Lcom/dchoc/hud/HUDObject;-><init>(B)V

    invoke-virtual {p0, p1, p2}, Lcom/dchoc/hud/HUDSlot;->init(Ljava/lang/Object;Lcom/dchoc/hud/HUDObject;)V

    return-void
.end method

.method private applyAmountText(Lcom/dchoc/hud/HUDAutoTextField;I)V
    .locals 2

    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mInventoryItem:Lcom/dchoc/idead/player/InventoryItem;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mInventoryItem:Lcom/dchoc/idead/player/InventoryItem;

    invoke-virtual {v0}, Lcom/dchoc/idead/player/InventoryItem;->getType()I

    move-result v0

    const/16 v1, 0x773

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mInventoryItem:Lcom/dchoc/idead/player/InventoryItem;

    invoke-virtual {v0}, Lcom/dchoc/idead/player/InventoryItem;->isUsingAmmo()Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, ""

    invoke-virtual {p1, v0, p2}, Lcom/dchoc/hud/HUDAutoTextField;->setText(Ljava/lang/String;I)V

    :goto_0
    return-void

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "x"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/dchoc/hud/HUDSlot;->mInventoryItem:Lcom/dchoc/idead/player/InventoryItem;

    invoke-virtual {v1}, Lcom/dchoc/idead/player/InventoryItem;->getAmount()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0, p2}, Lcom/dchoc/hud/HUDAutoTextField;->setText(Ljava/lang/String;I)V

    goto :goto_0

    :cond_1
    const-string v0, ""

    invoke-virtual {p1, v0, p2}, Lcom/dchoc/hud/HUDAutoTextField;->setText(Ljava/lang/String;I)V

    goto :goto_0
.end method

.method private applyDescriptionText(Lcom/dchoc/hud/HUDAutoTextField;I)V
    .locals 2

    if-nez p1, :cond_0

    :goto_0
    return-void

    :cond_0
    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mItem:Lcom/dchoc/idead/items/Item;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mItem:Lcom/dchoc/idead/items/Item;

    invoke-static {v0, p1, p2}, Lcom/dchoc/hud/HUDSlot;->applyItemDescription(Lcom/dchoc/idead/items/Item;Lcom/dchoc/hud/HUDAutoTextField;I)V

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mInventoryItem:Lcom/dchoc/idead/player/InventoryItem;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mInventoryItem:Lcom/dchoc/idead/player/InventoryItem;

    invoke-virtual {v0}, Lcom/dchoc/idead/player/InventoryItem;->getItem()Lcom/dchoc/idead/items/Item;

    move-result-object v0

    invoke-static {v0, p1, p2}, Lcom/dchoc/hud/HUDSlot;->applyItemDescription(Lcom/dchoc/idead/items/Item;Lcom/dchoc/hud/HUDAutoTextField;I)V

    goto :goto_0

    :cond_2
    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mInAppProduct:Lcom/dchoc/toolkit/Product;

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mInAppProduct:Lcom/dchoc/toolkit/Product;

    invoke-virtual {v0}, Lcom/dchoc/toolkit/Product;->getDchocId()I

    move-result v0

    const/16 v1, 0x8

    if-ne v0, v1, :cond_3

    const-string v0, "Earn a Reward!"

    invoke-virtual {p1, v0, p2}, Lcom/dchoc/hud/HUDAutoTextField;->setText(Ljava/lang/String;I)V

    goto :goto_0

    :cond_3
    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mInAppProduct:Lcom/dchoc/toolkit/Product;

    invoke-virtual {v0}, Lcom/dchoc/toolkit/Product;->getDescription()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0, p2}, Lcom/dchoc/hud/HUDAutoTextField;->setText(Ljava/lang/String;I)V

    goto :goto_0

    :cond_4
    const-string v0, ""

    invoke-virtual {p1, v0, p2}, Lcom/dchoc/hud/HUDAutoTextField;->setText(Ljava/lang/String;I)V

    goto :goto_0
.end method

.method private applyEquippedText(Lcom/dchoc/hud/HUDAutoTextField;I)V
    .locals 5

    const/16 v4, 0x773

    const/16 v1, 0x87

    const/4 v2, -0x1

    if-nez p1, :cond_0

    :goto_0
    return-void

    :cond_0
    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mItem:Lcom/dchoc/idead/items/Item;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mItem:Lcom/dchoc/idead/items/Item;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/Item;->getType()I

    move-result v0

    const/16 v3, 0x777

    if-ne v0, v3, :cond_1

    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mItem:Lcom/dchoc/idead/items/Item;

    check-cast v0, Lcom/dchoc/idead/items/AvatarItem;

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getActiveAvatar()Lcom/dchoc/idead/player/AvatarDescription;

    move-result-object v3

    if-eqz v3, :cond_4

    invoke-virtual {v3, v0}, Lcom/dchoc/idead/player/AvatarDescription;->isEquipped(Lcom/dchoc/idead/items/AvatarItem;)Z

    move-result v0

    if-eqz v0, :cond_4

    move v0, v1

    :goto_1
    if-eq v0, v2, :cond_3

    invoke-virtual {p1, v0, p2}, Lcom/dchoc/hud/HUDAutoTextField;->setText(II)V

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mItem:Lcom/dchoc/idead/items/Item;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/Item;->getType()I

    move-result v0

    if-ne v0, v4, :cond_4

    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mItem:Lcom/dchoc/idead/items/Item;

    check-cast v0, Lcom/dchoc/idead/items/WeaponItem;

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getInventory()Lcom/dchoc/idead/player/Inventory;

    move-result-object v1

    invoke-virtual {v0}, Lcom/dchoc/idead/items/WeaponItem;->getAmmoUsage()I

    move-result v3

    if-nez v3, :cond_4

    invoke-virtual {v1, v0}, Lcom/dchoc/idead/player/Inventory;->getItemCount(Lcom/dchoc/idead/items/Item;)I

    move-result v0

    if-lez v0, :cond_4

    const/16 v0, 0x22

    goto :goto_1

    :cond_2
    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mInventoryItem:Lcom/dchoc/idead/player/InventoryItem;

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mInventoryItem:Lcom/dchoc/idead/player/InventoryItem;

    invoke-virtual {v0}, Lcom/dchoc/idead/player/InventoryItem;->getItem()Lcom/dchoc/idead/items/Item;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/items/Item;->getType()I

    move-result v3

    if-ne v3, v4, :cond_4

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getActiveAvatar()Lcom/dchoc/idead/player/AvatarDescription;

    move-result-object v3

    invoke-virtual {v3}, Lcom/dchoc/idead/player/AvatarDescription;->getWeapon()Lcom/dchoc/idead/items/WeaponItem;

    move-result-object v3

    if-eqz v3, :cond_4

    invoke-virtual {v3}, Lcom/dchoc/idead/items/WeaponItem;->getID()I

    move-result v3

    invoke-virtual {v0}, Lcom/dchoc/idead/items/Item;->getID()I

    move-result v0

    if-ne v3, v0, :cond_4

    move v0, v1

    goto :goto_1

    :cond_3
    const-string v0, ""

    invoke-virtual {p1, v0, p2}, Lcom/dchoc/hud/HUDAutoTextField;->setText(Ljava/lang/String;I)V

    goto :goto_0

    :cond_4
    move v0, v2

    goto :goto_1
.end method

.method private static applyItemDescription(Lcom/dchoc/idead/items/Item;Lcom/dchoc/hud/HUDAutoTextField;I)V
    .locals 9

    const/high16 v5, 0x42700000    # 60.0f

    const/high16 v3, 0x41c00000    # 24.0f

    const/4 v4, -0x1

    if-nez p0, :cond_0

    :goto_0
    return-void

    :cond_0
    invoke-virtual {p0}, Lcom/dchoc/idead/items/Item;->getType()I

    move-result v0

    sparse-switch v0, :sswitch_data_0

    invoke-virtual {p0}, Lcom/dchoc/idead/items/Item;->getDescription()I

    move-result v0

    invoke-virtual {p1, v0, p2}, Lcom/dchoc/hud/HUDAutoTextField;->setText(II)V

    goto :goto_0

    :sswitch_0
    move-object v0, p0

    check-cast v0, Lcom/dchoc/idead/items/FarmingItem;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/FarmingItem;->getGrowingTime()I

    move-result v1

    int-to-float v1, v1

    const v2, 0x476a6000    # 60000.0f

    div-float/2addr v1, v2

    cmpl-float v2, v1, v5

    if-ltz v2, :cond_1

    div-float/2addr v1, v5

    cmpl-float v2, v1, v3

    if-lez v2, :cond_1

    div-float/2addr v1, v3

    :cond_1
    float-to-double v1, v1

    invoke-static {v1, v2}, Ljava/lang/Math;->floor(D)D

    move-result-wide v1

    double-to-int v1, v1

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0}, Lcom/dchoc/idead/items/Item;->getSubType()I

    move-result v1

    const/16 v2, 0x792

    if-ne v1, v2, :cond_2

    invoke-virtual {p0}, Lcom/dchoc/idead/items/Item;->getID()I

    move-result v1

    const/16 v2, 0x79c

    if-eq v1, v2, :cond_2

    invoke-virtual {p0}, Lcom/dchoc/idead/items/Item;->getDescription()I

    move-result v0

    invoke-virtual {p1, v0, p2, v3, v4}, Lcom/dchoc/hud/HUDAutoTextField;->setText(IILjava/lang/String;I)V

    goto :goto_0

    :cond_2
    invoke-virtual {v0}, Lcom/dchoc/idead/items/FarmingItem;->getRewardFood()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0}, Lcom/dchoc/idead/items/FarmingItem;->getRewardCoins()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p0}, Lcom/dchoc/idead/items/Item;->getDescription()I

    move-result v1

    move-object v0, p1

    move v2, p2

    move v6, v4

    move v8, v4

    invoke-virtual/range {v0 .. v8}, Lcom/dchoc/hud/HUDAutoTextField;->setText(IILjava/lang/String;ILjava/lang/String;ILjava/lang/String;I)V

    goto :goto_0

    :sswitch_1
    move-object v0, p0

    check-cast v0, Lcom/dchoc/idead/items/WeaponItem;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/WeaponItem;->getDamage()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0}, Lcom/dchoc/idead/items/WeaponItem;->getAmmoUsage()I

    move-result v1

    if-eqz v1, :cond_3

    invoke-virtual {p0}, Lcom/dchoc/idead/items/Item;->getSubType()I

    move-result v1

    const/16 v2, 0x4f

    if-eq v1, v2, :cond_3

    invoke-virtual {p0}, Lcom/dchoc/idead/items/Item;->getID()I

    move-result v1

    const/16 v2, 0x80d

    if-ne v1, v2, :cond_4

    :cond_3
    invoke-virtual {p0}, Lcom/dchoc/idead/items/Item;->getDescription()I

    move-result v0

    invoke-virtual {p1, v0, p2, v3, v4}, Lcom/dchoc/hud/HUDAutoTextField;->setText(IILjava/lang/String;I)V

    goto/16 :goto_0

    :cond_4
    invoke-virtual {v0}, Lcom/dchoc/idead/items/WeaponItem;->getMaxAmmo()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0}, Lcom/dchoc/idead/items/Item;->getDescription()I

    move-result v1

    move-object v0, p1

    move v2, p2

    move v6, v4

    invoke-virtual/range {v0 .. v6}, Lcom/dchoc/hud/HUDAutoTextField;->setText(IILjava/lang/String;ILjava/lang/String;I)V

    goto/16 :goto_0

    nop

    :sswitch_data_0
    .sparse-switch
        0x62f -> :sswitch_0
        0x773 -> :sswitch_1
    .end sparse-switch
.end method

.method private applyTitleText(Lcom/dchoc/hud/HUDAutoTextField;I)V
    .locals 2

    if-nez p1, :cond_0

    :goto_0
    return-void

    :cond_0
    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mItem:Lcom/dchoc/idead/items/Item;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mItem:Lcom/dchoc/idead/items/Item;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/Item;->getTitle()I

    move-result v0

    invoke-virtual {p1, v0, p2}, Lcom/dchoc/hud/HUDAutoTextField;->setText(II)V

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mInAppProduct:Lcom/dchoc/toolkit/Product;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mInAppProduct:Lcom/dchoc/toolkit/Product;

    invoke-virtual {v0}, Lcom/dchoc/toolkit/Product;->getDchocId()I

    move-result v0

    const/16 v1, 0x8

    if-ne v0, v1, :cond_2

    const-string v0, "FREE CASH"

    invoke-virtual {p1, v0, p2}, Lcom/dchoc/hud/HUDAutoTextField;->setText(Ljava/lang/String;I)V

    goto :goto_0

    :cond_2
    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mInAppProduct:Lcom/dchoc/toolkit/Product;

    invoke-virtual {v0}, Lcom/dchoc/toolkit/Product;->getTitle()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0, p2}, Lcom/dchoc/hud/HUDAutoTextField;->setText(Ljava/lang/String;I)V

    goto :goto_0

    :cond_3
    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mInventoryItem:Lcom/dchoc/idead/player/InventoryItem;

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mInventoryItem:Lcom/dchoc/idead/player/InventoryItem;

    invoke-virtual {v0}, Lcom/dchoc/idead/player/InventoryItem;->getItem()Lcom/dchoc/idead/items/Item;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/items/Item;->getTitle()I

    move-result v0

    invoke-virtual {p1, v0, p2}, Lcom/dchoc/hud/HUDAutoTextField;->setText(II)V

    goto :goto_0

    :cond_4
    const-string v0, ""

    invoke-virtual {p1, v0, p2}, Lcom/dchoc/hud/HUDAutoTextField;->setText(Ljava/lang/String;I)V

    goto :goto_0
.end method

.method private applyUnlockByLevelText(Lcom/dchoc/hud/HUDAutoTextField;I)V
    .locals 3

    const/4 v1, -0x1

    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mItem:Lcom/dchoc/idead/items/Item;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mItem:Lcom/dchoc/idead/items/Item;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/Item;->getType()I

    move-result v0

    const/16 v2, 0x773

    if-ne v0, v2, :cond_0

    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mItem:Lcom/dchoc/idead/items/Item;

    check-cast v0, Lcom/dchoc/idead/items/WeaponItem;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/WeaponItem;->getRequiredLevel()I

    move-result v0

    :goto_0
    if-gtz v0, :cond_1

    const-string v0, ""

    invoke-virtual {p1, v0, p2}, Lcom/dchoc/hud/HUDAutoTextField;->setText(Ljava/lang/String;I)V

    :goto_1
    return-void

    :cond_0
    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mItem:Lcom/dchoc/idead/items/Item;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/Item;->getType()I

    move-result v0

    const/16 v2, 0x777

    if-ne v0, v2, :cond_2

    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mItem:Lcom/dchoc/idead/items/Item;

    check-cast v0, Lcom/dchoc/idead/items/AvatarItem;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/AvatarItem;->getRequiredLevel()I

    move-result v0

    goto :goto_0

    :cond_1
    const/16 v2, 0xa85

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v2, p2, v0, v1}, Lcom/dchoc/hud/HUDAutoTextField;->setText(IILjava/lang/String;I)V

    goto :goto_1

    :cond_2
    move v0, v1

    goto :goto_0
.end method

.method private applyUnlockByMissionText(Lcom/dchoc/hud/HUDAutoTextField;I)V
    .locals 3

    const/16 v2, 0x8

    if-nez p1, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mItem:Lcom/dchoc/idead/items/Item;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mItem:Lcom/dchoc/idead/items/Item;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/Item;->getID()I

    move-result v0

    const/16 v1, 0x7a1

    if-ne v0, v1, :cond_2

    const/16 v0, 0xa71

    invoke-virtual {p1, v0, p2}, Lcom/dchoc/hud/HUDAutoTextField;->setText(II)V

    goto :goto_0

    :cond_2
    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mInAppProduct:Lcom/dchoc/toolkit/Product;

    if-eqz v0, :cond_5

    sget-boolean v0, Lcom/dchoc/hud/HUDSlot;->googleButtonPressed:Z

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mInAppProduct:Lcom/dchoc/toolkit/Product;

    invoke-virtual {v0}, Lcom/dchoc/toolkit/Product;->getDchocId()I

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mInAppProduct:Lcom/dchoc/toolkit/Product;

    invoke-virtual {v0}, Lcom/dchoc/toolkit/Product;->getDchocId()I

    move-result v0

    if-ne v0, v2, :cond_5

    :cond_3
    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mInAppProduct:Lcom/dchoc/toolkit/Product;

    invoke-virtual {v0}, Lcom/dchoc/toolkit/Product;->getDchocId()I

    move-result v0

    if-ne v0, v2, :cond_4

    iget-boolean v0, p0, Lcom/dchoc/hud/HUDSlot;->adsAvailable:Z

    if-nez v0, :cond_0

    const-string v0, "Ads not Available."

    invoke-virtual {p1, v0, p2}, Lcom/dchoc/hud/HUDAutoTextField;->setText(Ljava/lang/String;I)V

    goto :goto_0

    :cond_4
    const/16 v0, 0xb1e

    invoke-virtual {p1, v0, p2}, Lcom/dchoc/hud/HUDAutoTextField;->setText(II)V

    goto :goto_0

    :cond_5
    const/16 v0, 0x66b

    invoke-virtual {p1, v0, p2}, Lcom/dchoc/hud/HUDAutoTextField;->setText(II)V

    goto :goto_0
.end method

.method private callFortumo(ZZ)V
    .locals 5

    invoke-static {}, Lcom/dchoc/DCiDead;->getSplitHandler()Landroid/os/Handler;

    move-result-object v1

    invoke-virtual {v1}, Landroid/os/Handler;->obtainMessage()Landroid/os/Message;

    move-result-object v2

    new-instance v3, Landroid/os/Bundle;

    invoke-direct {v3}, Landroid/os/Bundle;-><init>()V

    const/4 v0, 0x0

    if-eqz p1, :cond_1

    const/16 v0, 0x64

    :cond_0
    :goto_0
    const-string v4, "ProductToBuyId"

    invoke-virtual {v3, v4, v0}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    invoke-virtual {v2, v3}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v0

    shr-int/lit8 v0, v0, 0x1

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    move-result v1

    mul-int/lit8 v1, v1, 0x2

    div-int/lit8 v1, v1, 0x3

    invoke-static {v0, v1}, Lcom/dchoc/iphonewrappers/ActivityWrapper;->show(II)V

    return-void

    :cond_1
    if-eqz p2, :cond_0

    const/16 v0, 0xc8

    goto :goto_0
.end method

.method private callGooglePaypal()V
    .locals 4

    const/4 v3, 0x6

    const/4 v2, 0x5

    sget-boolean v0, Lcom/dchoc/toolkit/Statics;->USE_ONLY_GOOGLE_IN_APP_PURCHASE:Z

    if-nez v0, :cond_0

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->isNetworkAvailable()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {}, Lcom/dchoc/DCiDead;->getNetworkHandler()Landroid/os/Handler;

    move-result-object v0

    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    :cond_0
    :goto_0
    return-void

    :cond_1
    const/16 v0, 0x16

    invoke-static {v0}, Lcom/dchoc/hud/WindowManager;->getWindow(I)Lcom/dchoc/windows/Window;

    move-result-object v0

    check-cast v0, Lcom/dchoc/windows/WindowMarket;

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getUsedPaymentManager()Lcom/dchoc/toolkit/IPaymentManager;

    move-result-object v1

    invoke-interface {v1}, Lcom/dchoc/toolkit/IPaymentManager;->requestAvailableProducts()V

    sget v1, Lcom/dchoc/windows/WindowMarket;->mMarketMode:I

    if-ne v1, v3, :cond_3

    sget-object v1, Lcom/dchoc/windows/WindowMarket;->mMarketArea:[Lcom/dchoc/hud/HUDTouchArea;

    aget-object v1, v1, v3

    invoke-virtual {v1}, Lcom/dchoc/hud/HUDTouchArea;->removeItems()V

    sget-object v1, Lcom/dchoc/windows/WindowMarket;->mMarketArea:[Lcom/dchoc/hud/HUDTouchArea;

    aget-object v1, v1, v3

    sget-object v2, Lcom/dchoc/windows/WindowMarket;->mCashItems:Ljava/util/Vector;

    invoke-virtual {v1, v2}, Lcom/dchoc/hud/HUDTouchArea;->addItems(Ljava/util/Vector;)V

    :cond_2
    :goto_1
    invoke-virtual {v0}, Lcom/dchoc/windows/WindowMarket;->requestCashAndCoinds()V

    invoke-virtual {v0}, Lcom/dchoc/windows/WindowMarket;->refreshMarket()V

    goto :goto_0

    :cond_3
    sget v1, Lcom/dchoc/windows/WindowMarket;->mMarketMode:I

    if-ne v1, v2, :cond_2

    sget-object v1, Lcom/dchoc/windows/WindowMarket;->mMarketArea:[Lcom/dchoc/hud/HUDTouchArea;

    aget-object v1, v1, v2

    invoke-virtual {v1}, Lcom/dchoc/hud/HUDTouchArea;->removeItems()V

    sget-object v1, Lcom/dchoc/windows/WindowMarket;->mMarketArea:[Lcom/dchoc/hud/HUDTouchArea;

    aget-object v1, v1, v2

    sget-object v2, Lcom/dchoc/windows/WindowMarket;->mCoinItems:Ljava/util/Vector;

    invoke-virtual {v1, v2}, Lcom/dchoc/hud/HUDTouchArea;->addItems(Ljava/util/Vector;)V

    goto :goto_1
.end method

.method private doAction()V
    .locals 10

    const/16 v2, 0x777

    const/16 v4, 0xe

    const/16 v9, 0x16

    const/4 v7, 0x0

    const/4 v5, 0x1

    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mItem:Lcom/dchoc/idead/items/Item;

    if-eqz v0, :cond_b

    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mItem:Lcom/dchoc/idead/items/Item;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/Item;->getType()I

    move-result v0

    sparse-switch v0, :sswitch_data_0

    :cond_0
    :goto_0
    if-eqz v7, :cond_1

    :cond_1
    return-void

    :sswitch_0
    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mItem:Lcom/dchoc/idead/items/Item;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/Item;->getPrice()I

    move-result v0

    if-gtz v0, :cond_3

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getInventory()Lcom/dchoc/idead/player/Inventory;

    move-result-object v0

    iget-object v1, p0, Lcom/dchoc/hud/HUDSlot;->mItem:Lcom/dchoc/idead/items/Item;

    invoke-virtual {v1}, Lcom/dchoc/idead/items/Item;->getID()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/dchoc/idead/player/Inventory;->getItemCount(I)I

    move-result v0

    if-nez v0, :cond_2

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getInventory()Lcom/dchoc/idead/player/Inventory;

    move-result-object v0

    iget-object v1, p0, Lcom/dchoc/hud/HUDSlot;->mItem:Lcom/dchoc/idead/items/Item;

    invoke-virtual {v0, v1, v5}, Lcom/dchoc/idead/player/Inventory;->addItem(Lcom/dchoc/idead/items/Item;I)Lcom/dchoc/idead/player/InventoryItem;

    :cond_2
    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mItem:Lcom/dchoc/idead/items/Item;

    invoke-static {v0, v5}, Lcom/dchoc/idead/player/PlayerProfile;->useItem(Lcom/dchoc/idead/items/Item;Z)Z

    goto :goto_0

    :cond_3
    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getInventory()Lcom/dchoc/idead/player/Inventory;

    move-result-object v0

    iget-object v1, p0, Lcom/dchoc/hud/HUDSlot;->mItem:Lcom/dchoc/idead/items/Item;

    invoke-virtual {v1}, Lcom/dchoc/idead/items/Item;->getID()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/dchoc/idead/player/Inventory;->getItemCount(I)I

    move-result v0

    if-lez v0, :cond_4

    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mItem:Lcom/dchoc/idead/items/Item;

    invoke-static {v0, v5}, Lcom/dchoc/idead/player/PlayerProfile;->useItem(Lcom/dchoc/idead/items/Item;Z)Z

    goto :goto_0

    :cond_4
    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mItem:Lcom/dchoc/idead/items/Item;

    invoke-static {v0, v5}, Lcom/dchoc/idead/player/PlayerProfile;->buyItem(Lcom/dchoc/idead/items/Item;I)Lcom/dchoc/idead/player/InventoryItem;

    move-result-object v0

    if-eqz v0, :cond_13

    iget-object v1, p0, Lcom/dchoc/hud/HUDSlot;->mItem:Lcom/dchoc/idead/items/Item;

    invoke-virtual {v1}, Lcom/dchoc/idead/items/Item;->getType()I

    move-result v1

    if-eq v1, v2, :cond_5

    invoke-static {}, Lcom/dchoc/hud/WindowManager;->closeWindow()V

    :cond_5
    invoke-static {v0, v5}, Lcom/dchoc/idead/player/PlayerProfile;->useItem(Lcom/dchoc/idead/player/InventoryItem;Z)Z

    :goto_1
    move v7, v5

    goto :goto_0

    :sswitch_1
    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mItem:Lcom/dchoc/idead/items/Item;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/Item;->getID()I

    move-result v0

    const/16 v1, 0xbc1

    if-ne v0, v1, :cond_6

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->clear()V

    const-string v1, "Level"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, ""

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "Tapjoy Get Free Energy Clicked"

    invoke-static {v1, v0}, Lcom/flurry/android/FlurryAgent;->logEvent(Ljava/lang/String;Ljava/util/Map;)V

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->PRODUCT:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v2, "Tapjoy Get Free Energy Clicked"

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->GAME_CURRENCY_DELTA:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v2, "0"

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->GAME_CURRENCY_BALANCE:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, ""

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getEnergy()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->USER_ACTION:Lcom/dchoc/amagicbox/Constants$EventParameter;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$UserAction;->CLICKED:Lcom/dchoc/amagicbox/Constants$UserAction;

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

    const-string v3, "Earn Energy"

    invoke-virtual {v1, v2, v3, v0}, Lcom/dchoc/amagicbox/AMagicBox;->trackEvent(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Z

    invoke-static {}, Lcom/dchoc/TapjoyWrapper;->getInstance()Lcom/dchoc/TapjoyWrapper;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/TapjoyWrapper;->showMarketPlace()V

    goto/16 :goto_0

    :cond_6
    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mItem:Lcom/dchoc/idead/items/Item;

    invoke-static {v0, v5}, Lcom/dchoc/idead/player/PlayerProfile;->buyItem(Lcom/dchoc/idead/items/Item;I)Lcom/dchoc/idead/player/InventoryItem;

    move-result-object v0

    if-eqz v0, :cond_12

    invoke-static {v0, v5}, Lcom/dchoc/idead/player/PlayerProfile;->useItem(Lcom/dchoc/idead/player/InventoryItem;Z)Z

    invoke-static {}, Lcom/dchoc/hud/WindowManager;->closeWindow()V

    :goto_2
    move v7, v5

    goto/16 :goto_0

    :sswitch_2
    sget-boolean v0, Lcom/dchoc/toolkit/Statics;->USE_ONLY_GOOGLE_IN_APP_PURCHASE:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mItem:Lcom/dchoc/idead/items/Item;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/Item;->getPrice()I

    move-result v0

    sparse-switch v0, :sswitch_data_1

    goto/16 :goto_0

    :sswitch_3
    sput-boolean v5, Lcom/dchoc/hud/HUDSlot;->googleButtonPressed:Z

    sput-boolean v7, Lcom/dchoc/hud/HUDSlot;->paypalButtonPressed:Z

    sput-boolean v7, Lcom/dchoc/hud/HUDSlot;->fortumoButtonPressed:Z

    invoke-direct {p0}, Lcom/dchoc/hud/HUDSlot;->callGooglePaypal()V

    goto/16 :goto_0

    :sswitch_4
    sput-boolean v7, Lcom/dchoc/hud/HUDSlot;->googleButtonPressed:Z

    sput-boolean v7, Lcom/dchoc/hud/HUDSlot;->paypalButtonPressed:Z

    sput-boolean v5, Lcom/dchoc/hud/HUDSlot;->fortumoButtonPressed:Z

    sget v0, Lcom/dchoc/windows/WindowMarket;->mMarketMode:I

    const/4 v1, 0x6

    if-ne v0, v1, :cond_8

    sput-boolean v5, Lcom/dchoc/hud/HUDSlot;->cashfortumo:Z

    sput-boolean v7, Lcom/dchoc/hud/HUDSlot;->coinfortumo:Z

    :cond_7
    :goto_3
    invoke-static {}, Lcom/dchoc/hud/WindowManager;->closeWindow()V

    sget-boolean v0, Lcom/dchoc/hud/HUDSlot;->cashfortumo:Z

    sget-boolean v1, Lcom/dchoc/hud/HUDSlot;->coinfortumo:Z

    invoke-direct {p0, v0, v1}, Lcom/dchoc/hud/HUDSlot;->callFortumo(ZZ)V

    goto/16 :goto_0

    :cond_8
    sget v0, Lcom/dchoc/windows/WindowMarket;->mMarketMode:I

    const/4 v1, 0x5

    if-ne v0, v1, :cond_7

    sput-boolean v7, Lcom/dchoc/hud/HUDSlot;->cashfortumo:Z

    sput-boolean v5, Lcom/dchoc/hud/HUDSlot;->coinfortumo:Z

    goto :goto_3

    :sswitch_5
    sput-boolean v7, Lcom/dchoc/hud/HUDSlot;->googleButtonPressed:Z

    sput-boolean v5, Lcom/dchoc/hud/HUDSlot;->paypalButtonPressed:Z

    sput-boolean v7, Lcom/dchoc/hud/HUDSlot;->fortumoButtonPressed:Z

    invoke-direct {p0}, Lcom/dchoc/hud/HUDSlot;->callGooglePaypal()V

    goto/16 :goto_0

    :sswitch_6
    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mItem:Lcom/dchoc/idead/items/Item;

    invoke-static {v0, v5}, Lcom/dchoc/idead/player/PlayerProfile;->buyItem(Lcom/dchoc/idead/items/Item;I)Lcom/dchoc/idead/player/InventoryItem;

    move-result-object v0

    if-eqz v0, :cond_11

    invoke-static {v0, v5}, Lcom/dchoc/idead/player/PlayerProfile;->useItem(Lcom/dchoc/idead/player/InventoryItem;Z)Z

    invoke-static {v9}, Lcom/dchoc/hud/WindowManager;->getWindow(I)Lcom/dchoc/windows/Window;

    move-result-object v0

    check-cast v0, Lcom/dchoc/windows/WindowMarket;

    invoke-virtual {v0}, Lcom/dchoc/windows/WindowMarket;->isOpened()Z

    move-result v0

    if-eqz v0, :cond_9

    :goto_4
    move v7, v5

    goto/16 :goto_0

    :cond_9
    invoke-static {}, Lcom/dchoc/hud/WindowManager;->closeWindow()V

    goto :goto_4

    :sswitch_7
    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mItem:Lcom/dchoc/idead/items/Item;

    invoke-static {v0, v5, v5}, Lcom/dchoc/idead/player/PlayerProfile;->canBuy(Lcom/dchoc/idead/items/Item;IZ)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/dchoc/hud/WindowManager;->closeWindow()V

    invoke-static {}, Lcom/dchoc/idead/GameEngine;->getInstance()Lcom/dchoc/idead/GameEngine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/GameEngine;->getScene()Lcom/dchoc/idead/isometric/IsometricScene;

    move-result-object v8

    invoke-virtual {v8}, Lcom/dchoc/idead/isometric/IsometricScene;->getPlayer()Lcom/dchoc/idead/characters/PlayerCharacter;

    move-result-object v0

    iget-object v1, p0, Lcom/dchoc/hud/HUDSlot;->mItem:Lcom/dchoc/idead/items/Item;

    invoke-virtual {v1}, Lcom/dchoc/idead/items/Item;->getLayer()I

    move-result v1

    if-ne v1, v5, :cond_10

    move v6, v7

    :goto_5
    invoke-virtual {v0}, Lcom/dchoc/idead/characters/PlayerCharacter;->getX()F

    move-result v1

    invoke-virtual {v0}, Lcom/dchoc/idead/characters/PlayerCharacter;->getY()F

    move-result v0

    invoke-virtual {v8, v1, v0}, Lcom/dchoc/idead/isometric/IsometricScene;->getTileAt(FF)Lcom/dchoc/idead/isometric/IsometricTile;

    move-result-object v0

    const/4 v1, 0x2

    const/16 v2, 0x19

    iget-object v3, p0, Lcom/dchoc/hud/HUDSlot;->mItem:Lcom/dchoc/idead/items/Item;

    invoke-virtual {v3}, Lcom/dchoc/idead/items/Item;->getTileSizeX()I

    move-result v3

    iget-object v4, p0, Lcom/dchoc/hud/HUDSlot;->mItem:Lcom/dchoc/idead/items/Item;

    invoke-virtual {v4}, Lcom/dchoc/idead/items/Item;->getTileSizeY()I

    move-result v4

    invoke-static/range {v0 .. v6}, Lcom/dchoc/idead/isometric/IsometricUtils;->getTileAsSpiralSearch(Lcom/dchoc/idead/isometric/IsometricTile;IIIIZZ)Lcom/dchoc/idead/isometric/IsometricTile;

    move-result-object v0

    if-nez v0, :cond_a

    invoke-virtual {v8}, Lcom/dchoc/idead/isometric/IsometricScene;->getTileAtCenterOfScreen()Lcom/dchoc/idead/isometric/IsometricTile;

    move-result-object v0

    :cond_a
    iget-object v1, p0, Lcom/dchoc/hud/HUDSlot;->mItem:Lcom/dchoc/idead/items/Item;

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricTile;->getX()F

    move-result v2

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricTile;->getY()F

    move-result v0

    invoke-virtual {v8, v1, v2, v0}, Lcom/dchoc/idead/isometric/IsometricScene;->createObject(Lcom/dchoc/idead/items/Item;FF)Lcom/dchoc/idead/isometric/IsometricObject;

    move-result-object v0

    invoke-virtual {v8, v0}, Lcom/dchoc/idead/isometric/IsometricScene;->setSelectedObject(Lcom/dchoc/idead/isometric/IsometricObject;)V

    invoke-virtual {v8}, Lcom/dchoc/idead/isometric/IsometricScene;->checkSelectedObjectAtValidPosition()V

    invoke-virtual {v8, v0}, Lcom/dchoc/idead/isometric/IsometricScene;->centerToObject(Lcom/dchoc/idead/isometric/IsometricObject;)V

    const/4 v0, 0x4

    invoke-static {v0}, Lcom/dchoc/hud/HUD;->changeState(I)V

    invoke-static {v9}, Lcom/dchoc/hud/WindowManager;->getWindow(I)Lcom/dchoc/windows/Window;

    move-result-object v0

    check-cast v0, Lcom/dchoc/windows/WindowMarket;

    invoke-virtual {v0}, Lcom/dchoc/windows/WindowMarket;->savePreviousMode()V

    goto/16 :goto_0

    :cond_b
    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mInAppProduct:Lcom/dchoc/toolkit/Product;

    if-eqz v0, :cond_e

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->isNetworkAvailable()Z

    move-result v0

    if-nez v0, :cond_c

    invoke-static {}, Lcom/dchoc/DCiDead;->getNetworkHandler()Landroid/os/Handler;

    move-result-object v0

    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    goto/16 :goto_0

    :cond_c
    invoke-static {v9}, Lcom/dchoc/hud/WindowManager;->getWindow(I)Lcom/dchoc/windows/Window;

    move-result-object v0

    check-cast v0, Lcom/dchoc/windows/WindowMarket;

    iget-object v1, p0, Lcom/dchoc/hud/HUDSlot;->mInAppProduct:Lcom/dchoc/toolkit/Product;

    invoke-virtual {v1}, Lcom/dchoc/toolkit/Product;->getDchocId()I

    move-result v1

    const/16 v2, 0x8

    if-ne v1, v2, :cond_d

    invoke-virtual {v0}, Lcom/dchoc/windows/WindowMarket;->showFlurryVideoAds()V

    goto/16 :goto_0

    :cond_d
    iget-object v1, p0, Lcom/dchoc/hud/HUDSlot;->mInAppProduct:Lcom/dchoc/toolkit/Product;

    iget-object v2, p0, Lcom/dchoc/hud/HUDSlot;->mInAppEvent:Lcom/dchoc/idead/tracking/BuyCurrencyEvent;

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/windows/WindowMarket;->startPurchase(Lcom/dchoc/toolkit/Product;Lcom/dchoc/idead/tracking/BuyCurrencyEvent;)V

    goto/16 :goto_0

    :cond_e
    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mInventoryItem:Lcom/dchoc/idead/player/InventoryItem;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mInventoryItem:Lcom/dchoc/idead/player/InventoryItem;

    invoke-virtual {v0}, Lcom/dchoc/idead/player/InventoryItem;->getType()I

    move-result v0

    sparse-switch v0, :sswitch_data_2

    goto/16 :goto_0

    :sswitch_8
    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mInventoryItem:Lcom/dchoc/idead/player/InventoryItem;

    invoke-virtual {v0}, Lcom/dchoc/idead/player/InventoryItem;->getItem()Lcom/dchoc/idead/items/Item;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/items/CollectibleItem;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/CollectibleItem;->hasPackagedItems()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-static {}, Lcom/dchoc/hud/WindowManager;->closeWindow()V

    const/4 v1, -0x1

    invoke-virtual {v0}, Lcom/dchoc/idead/items/CollectibleItem;->getPackagedItems()[[I

    move-result-object v2

    invoke-static {v1, v2}, Lcom/dchoc/idead/items/ItemManager;->calculateItem(I[[I)Lcom/dchoc/idead/items/Item;

    move-result-object v2

    if-eqz v2, :cond_f

    invoke-static {v4}, Lcom/dchoc/hud/WindowManager;->getWindow(I)Lcom/dchoc/windows/Window;

    move-result-object v1

    check-cast v1, Lcom/dchoc/windows/WindowNewItem;

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getInventory()Lcom/dchoc/idead/player/Inventory;

    move-result-object v3

    invoke-virtual {v3, v2, v5}, Lcom/dchoc/idead/player/Inventory;->addItem(Lcom/dchoc/idead/items/Item;I)Lcom/dchoc/idead/player/InventoryItem;

    invoke-virtual {v1, v2}, Lcom/dchoc/windows/WindowNewItem;->setItem(Lcom/dchoc/idead/items/Item;)V

    invoke-static {v4}, Lcom/dchoc/hud/WindowManager;->openWindow(I)V

    :goto_6
    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getInventory()Lcom/dchoc/idead/player/Inventory;

    move-result-object v1

    invoke-virtual {v1, v0, v5}, Lcom/dchoc/idead/player/Inventory;->removeItem(Lcom/dchoc/idead/items/Item;I)V

    goto/16 :goto_0

    :cond_f
    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v2, "----- unfortunately the gift box was empty"

    invoke-virtual {v1, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    goto :goto_6

    :sswitch_9
    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mInventoryItem:Lcom/dchoc/idead/player/InventoryItem;

    invoke-static {v0, v7}, Lcom/dchoc/idead/player/PlayerProfile;->useItem(Lcom/dchoc/idead/player/InventoryItem;Z)Z

    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mInventoryItem:Lcom/dchoc/idead/player/InventoryItem;

    invoke-virtual {v0}, Lcom/dchoc/idead/player/InventoryItem;->getType()I

    move-result v0

    if-eq v0, v2, :cond_0

    invoke-static {}, Lcom/dchoc/hud/WindowManager;->closeWindow()V

    goto/16 :goto_0

    :sswitch_a
    invoke-static {}, Lcom/dchoc/hud/WindowManager;->closeWindow()V

    invoke-static {}, Lcom/dchoc/idead/GameEngine;->getInstance()Lcom/dchoc/idead/GameEngine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/GameEngine;->getScene()Lcom/dchoc/idead/isometric/IsometricScene;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricScene;->getTileAtCenterOfScreen()Lcom/dchoc/idead/isometric/IsometricTile;

    move-result-object v1

    iget-object v2, p0, Lcom/dchoc/hud/HUDSlot;->mInventoryItem:Lcom/dchoc/idead/player/InventoryItem;

    invoke-virtual {v2}, Lcom/dchoc/idead/player/InventoryItem;->getItem()Lcom/dchoc/idead/items/Item;

    move-result-object v2

    invoke-virtual {v1}, Lcom/dchoc/idead/isometric/IsometricTile;->getX()F

    move-result v3

    invoke-virtual {v1}, Lcom/dchoc/idead/isometric/IsometricTile;->getY()F

    move-result v1

    invoke-virtual {v0, v2, v3, v1}, Lcom/dchoc/idead/isometric/IsometricScene;->createObject(Lcom/dchoc/idead/items/Item;FF)Lcom/dchoc/idead/isometric/IsometricObject;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/dchoc/idead/isometric/IsometricScene;->setSelectedObject(Lcom/dchoc/idead/isometric/IsometricObject;)V

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricScene;->checkSelectedObjectAtValidPosition()V

    const/4 v0, 0x3

    invoke-static {v0}, Lcom/dchoc/hud/HUD;->changeState(I)V

    goto/16 :goto_0

    :cond_10
    move v6, v5

    goto/16 :goto_5

    :cond_11
    move v5, v7

    goto/16 :goto_4

    :cond_12
    move v5, v7

    goto/16 :goto_2

    :cond_13
    move v5, v7

    goto/16 :goto_1

    nop

    :sswitch_data_0
    .sparse-switch
        0x65 -> :sswitch_1
        0x93 -> :sswitch_7
        0x195 -> :sswitch_7
        0x450 -> :sswitch_7
        0x62f -> :sswitch_7
        0x773 -> :sswitch_6
        0x777 -> :sswitch_0
        0xbbb -> :sswitch_2
    .end sparse-switch

    :sswitch_data_1
    .sparse-switch
        0x64 -> :sswitch_3
        0xc8 -> :sswitch_4
        0x12c -> :sswitch_5
    .end sparse-switch

    :sswitch_data_2
    .sparse-switch
        0x2f -> :sswitch_8
        0x65 -> :sswitch_9
        0x93 -> :sswitch_a
        0x195 -> :sswitch_a
        0x450 -> :sswitch_a
        0x62f -> :sswitch_a
        0x773 -> :sswitch_9
        0x777 -> :sswitch_9
    .end sparse-switch
.end method

.method private getButtonVisibility()Z
    .locals 4

    const/16 v3, 0x8

    const/4 v2, 0x0

    const/4 v1, 0x1

    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mItem:Lcom/dchoc/idead/items/Item;

    if-eqz v0, :cond_8

    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mItem:Lcom/dchoc/idead/items/Item;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/Item;->getType()I

    move-result v0

    const/16 v3, 0x773

    if-ne v0, v3, :cond_3

    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mItem:Lcom/dchoc/idead/items/Item;

    check-cast v0, Lcom/dchoc/idead/items/WeaponItem;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/WeaponItem;->getAmmoUsage()I

    move-result v3

    if-nez v3, :cond_1

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getInventory()Lcom/dchoc/idead/player/Inventory;

    move-result-object v3

    invoke-virtual {v3, v0}, Lcom/dchoc/idead/player/Inventory;->getItemCount(Lcom/dchoc/idead/items/Item;)I

    move-result v0

    if-lez v0, :cond_1

    move v1, v2

    :cond_0
    :goto_0
    return v1

    :cond_1
    invoke-direct {p0}, Lcom/dchoc/hud/HUDSlot;->getVisibleForLevelUpToUnlock()Z

    move-result v0

    if-nez v0, :cond_2

    invoke-direct {p0}, Lcom/dchoc/hud/HUDSlot;->getVisibleForCompleteQuestToUnlock()Z

    move-result v0

    if-nez v0, :cond_2

    move v0, v1

    :goto_1
    move v1, v0

    goto :goto_0

    :cond_2
    move v0, v2

    goto :goto_1

    :cond_3
    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mItem:Lcom/dchoc/idead/items/Item;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/Item;->getType()I

    move-result v0

    const/16 v3, 0x777

    if-ne v0, v3, :cond_5

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getActiveAvatar()Lcom/dchoc/idead/player/AvatarDescription;

    move-result-object v3

    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mItem:Lcom/dchoc/idead/items/Item;

    check-cast v0, Lcom/dchoc/idead/items/AvatarItem;

    invoke-virtual {v3, v0}, Lcom/dchoc/idead/player/AvatarDescription;->isEquipped(Lcom/dchoc/idead/items/AvatarItem;)Z

    move-result v0

    if-nez v0, :cond_4

    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mItem:Lcom/dchoc/idead/items/Item;

    check-cast v0, Lcom/dchoc/idead/items/AvatarItem;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/AvatarItem;->isLockedByLevel()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getInventory()Lcom/dchoc/idead/player/Inventory;

    move-result-object v0

    iget-object v3, p0, Lcom/dchoc/hud/HUDSlot;->mItem:Lcom/dchoc/idead/items/Item;

    invoke-virtual {v0, v3}, Lcom/dchoc/idead/player/Inventory;->getItemCount(Lcom/dchoc/idead/items/Item;)I

    move-result v0

    if-nez v0, :cond_0

    :cond_4
    move v1, v2

    goto :goto_0

    :cond_5
    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mItem:Lcom/dchoc/idead/items/Item;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/Item;->getType()I

    move-result v0

    const/16 v3, 0x62f

    if-ne v0, v3, :cond_6

    invoke-direct {p0}, Lcom/dchoc/hud/HUDSlot;->getVisibleForCompleteQuestToUnlock()Z

    move-result v0

    if-eqz v0, :cond_0

    move v1, v2

    goto :goto_0

    :cond_6
    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mItem:Lcom/dchoc/idead/items/Item;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/Item;->getType()I

    move-result v0

    const/16 v3, 0x93

    if-ne v0, v3, :cond_7

    invoke-direct {p0}, Lcom/dchoc/hud/HUDSlot;->getVisibleForCompleteQuestToUnlock()Z

    move-result v0

    if-eqz v0, :cond_0

    move v1, v2

    goto :goto_0

    :cond_7
    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mItem:Lcom/dchoc/idead/items/Item;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/Item;->getType()I

    move-result v0

    const/16 v3, 0x195

    if-ne v0, v3, :cond_0

    invoke-direct {p0}, Lcom/dchoc/hud/HUDSlot;->getVisibleForCompleteQuestToUnlock()Z

    move-result v0

    if-eqz v0, :cond_0

    move v1, v2

    goto :goto_0

    :cond_8
    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mInventoryItem:Lcom/dchoc/idead/player/InventoryItem;

    if-eqz v0, :cond_a

    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mInventoryItem:Lcom/dchoc/idead/player/InventoryItem;

    invoke-virtual {v0}, Lcom/dchoc/idead/player/InventoryItem;->getItem()Lcom/dchoc/idead/items/Item;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/items/Item;->getType()I

    move-result v0

    sparse-switch v0, :sswitch_data_0

    goto/16 :goto_0

    :sswitch_0
    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mInventoryItem:Lcom/dchoc/idead/player/InventoryItem;

    invoke-virtual {v0}, Lcom/dchoc/idead/player/InventoryItem;->getItem()Lcom/dchoc/idead/items/Item;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/items/CollectibleItem;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/CollectibleItem;->hasPackagedItems()Z

    move-result v0

    if-nez v0, :cond_0

    move v1, v2

    goto/16 :goto_0

    :sswitch_1
    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getActiveAvatar()Lcom/dchoc/idead/player/AvatarDescription;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/player/AvatarDescription;->getWeapon()Lcom/dchoc/idead/items/WeaponItem;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/items/WeaponItem;->getID()I

    move-result v0

    iget-object v3, p0, Lcom/dchoc/hud/HUDSlot;->mInventoryItem:Lcom/dchoc/idead/player/InventoryItem;

    invoke-virtual {v3}, Lcom/dchoc/idead/player/InventoryItem;->getItem()Lcom/dchoc/idead/items/Item;

    move-result-object v3

    invoke-virtual {v3}, Lcom/dchoc/idead/items/Item;->getID()I

    move-result v3

    if-ne v0, v3, :cond_0

    move v1, v2

    goto/16 :goto_0

    :sswitch_2
    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getActiveAvatar()Lcom/dchoc/idead/player/AvatarDescription;

    move-result-object v3

    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mItem:Lcom/dchoc/idead/items/Item;

    check-cast v0, Lcom/dchoc/idead/items/AvatarItem;

    invoke-virtual {v3, v0}, Lcom/dchoc/idead/player/AvatarDescription;->isEquipped(Lcom/dchoc/idead/items/AvatarItem;)Z

    move-result v0

    if-nez v0, :cond_9

    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mItem:Lcom/dchoc/idead/items/Item;

    check-cast v0, Lcom/dchoc/idead/items/AvatarItem;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/AvatarItem;->isLockedByLevel()Z

    move-result v0

    if-eqz v0, :cond_0

    :cond_9
    move v1, v2

    goto/16 :goto_0

    :cond_a
    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mInAppProduct:Lcom/dchoc/toolkit/Product;

    if-eqz v0, :cond_0

    sget-boolean v0, Lcom/dchoc/hud/HUDSlot;->googleButtonPressed:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mInAppProduct:Lcom/dchoc/toolkit/Product;

    invoke-virtual {v0}, Lcom/dchoc/toolkit/Product;->getDchocId()I

    move-result v0

    if-eqz v0, :cond_b

    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mInAppProduct:Lcom/dchoc/toolkit/Product;

    invoke-virtual {v0}, Lcom/dchoc/toolkit/Product;->getDchocId()I

    move-result v0

    if-ne v0, v3, :cond_0

    :cond_b
    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mInAppProduct:Lcom/dchoc/toolkit/Product;

    invoke-virtual {v0}, Lcom/dchoc/toolkit/Product;->getDchocId()I

    move-result v0

    if-ne v0, v3, :cond_c

    iget-boolean v0, p0, Lcom/dchoc/hud/HUDSlot;->adsAvailable:Z

    if-nez v0, :cond_0

    move v1, v2

    goto/16 :goto_0

    :cond_c
    move v1, v2

    goto/16 :goto_0

    nop

    :sswitch_data_0
    .sparse-switch
        0x2f -> :sswitch_0
        0x773 -> :sswitch_1
        0x777 -> :sswitch_2
    .end sparse-switch
.end method

.method private static getCurrencyResId(Lcom/dchoc/idead/items/Item;)I
    .locals 3

    const/4 v1, -0x1

    invoke-virtual {p0}, Lcom/dchoc/idead/items/Item;->getType()I

    move-result v0

    const/16 v2, 0x777

    if-ne v0, v2, :cond_0

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getActiveAvatar()Lcom/dchoc/idead/player/AvatarDescription;

    move-result-object v2

    move-object v0, p0

    check-cast v0, Lcom/dchoc/idead/items/AvatarItem;

    invoke-virtual {v2, v0}, Lcom/dchoc/idead/player/AvatarDescription;->isEquipped(Lcom/dchoc/idead/items/AvatarItem;)Z

    move-result v0

    if-eqz v0, :cond_0

    move v0, v1

    :goto_0
    return v0

    :cond_0
    invoke-virtual {p0}, Lcom/dchoc/idead/items/Item;->getCurrency()I

    move-result v0

    packed-switch v0, :pswitch_data_0

    :pswitch_0
    move v0, v1

    goto :goto_0

    :pswitch_1
    const v0, 0x104a3

    goto :goto_0

    :pswitch_2
    const v0, 0x1049f

    goto :goto_0

    :pswitch_3
    const v0, 0x104a7

    goto :goto_0

    :pswitch_4
    const v0, 0x104ab

    goto :goto_0

    nop

    :pswitch_data_0
    .packed-switch 0x7
        :pswitch_1
        :pswitch_0
        :pswitch_2
        :pswitch_0
        :pswitch_4
        :pswitch_0
        :pswitch_3
    .end packed-switch
.end method

.method private getIconForButton()I
    .locals 3

    const/4 v0, -0x1

    iget-object v1, p0, Lcom/dchoc/hud/HUDSlot;->mItem:Lcom/dchoc/idead/items/Item;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/dchoc/hud/HUDSlot;->mItem:Lcom/dchoc/idead/items/Item;

    invoke-virtual {v1}, Lcom/dchoc/idead/items/Item;->getType()I

    move-result v1

    packed-switch v1, :pswitch_data_0

    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mItem:Lcom/dchoc/idead/items/Item;

    invoke-static {v0}, Lcom/dchoc/hud/HUDSlot;->getCurrencyResId(Lcom/dchoc/idead/items/Item;)I

    move-result v0

    :cond_0
    :goto_0
    return v0

    :pswitch_0
    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getInventory()Lcom/dchoc/idead/player/Inventory;

    move-result-object v1

    iget-object v2, p0, Lcom/dchoc/hud/HUDSlot;->mItem:Lcom/dchoc/idead/items/Item;

    invoke-virtual {v1, v2}, Lcom/dchoc/idead/player/Inventory;->getItemCount(Lcom/dchoc/idead/items/Item;)I

    move-result v1

    if-gtz v1, :cond_0

    iget-object v1, p0, Lcom/dchoc/hud/HUDSlot;->mItem:Lcom/dchoc/idead/items/Item;

    invoke-virtual {v1}, Lcom/dchoc/idead/items/Item;->getPrice()I

    move-result v1

    if-lez v1, :cond_0

    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mItem:Lcom/dchoc/idead/items/Item;

    invoke-static {v0}, Lcom/dchoc/hud/HUDSlot;->getCurrencyResId(Lcom/dchoc/idead/items/Item;)I

    move-result v0

    goto :goto_0

    :pswitch_data_0
    .packed-switch 0x777
        :pswitch_0
    .end packed-switch
.end method

.method private getIconID()I
    .locals 1

    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mItem:Lcom/dchoc/idead/items/Item;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mItem:Lcom/dchoc/idead/items/Item;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/Item;->getIconAnimationID()I

    move-result v0

    :goto_0
    return v0

    :cond_0
    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mInAppProduct:Lcom/dchoc/toolkit/Product;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mInAppProduct:Lcom/dchoc/toolkit/Product;

    invoke-virtual {v0}, Lcom/dchoc/toolkit/Product;->getIconRid()I

    move-result v0

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mInventoryItem:Lcom/dchoc/idead/player/InventoryItem;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mInventoryItem:Lcom/dchoc/idead/player/InventoryItem;

    invoke-virtual {v0}, Lcom/dchoc/idead/player/InventoryItem;->getItem()Lcom/dchoc/idead/items/Item;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/items/Item;->getIconAnimationID()I

    move-result v0

    goto :goto_0

    :cond_2
    const/4 v0, -0x1

    goto :goto_0
.end method

.method private getIsButtonEnabled()Z
    .locals 5

    const/16 v4, 0xd

    const/4 v1, 0x1

    const/4 v0, 0x0

    iget-object v2, p0, Lcom/dchoc/hud/HUDSlot;->mItem:Lcom/dchoc/idead/items/Item;

    if-eqz v2, :cond_3

    invoke-static {}, Lcom/dchoc/hud/HUD;->getState()I

    move-result v2

    const/4 v3, 0x2

    if-ne v2, v3, :cond_2

    iget-object v2, p0, Lcom/dchoc/hud/HUDSlot;->mItem:Lcom/dchoc/idead/items/Item;

    invoke-virtual {v2}, Lcom/dchoc/idead/items/Item;->getType()I

    move-result v2

    sparse-switch v2, :sswitch_data_0

    :cond_0
    :goto_0
    return v0

    :sswitch_0
    iget-object v2, p0, Lcom/dchoc/hud/HUDSlot;->mItem:Lcom/dchoc/idead/items/Item;

    invoke-virtual {v2}, Lcom/dchoc/idead/items/Item;->getCurrency()I

    move-result v2

    if-ne v2, v4, :cond_1

    iget-object v2, p0, Lcom/dchoc/hud/HUDSlot;->mItem:Lcom/dchoc/idead/items/Item;

    invoke-virtual {v2}, Lcom/dchoc/idead/items/Item;->getPrice()I

    move-result v2

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getFood()I

    move-result v3

    if-gt v2, v3, :cond_0

    :cond_1
    move v0, v1

    goto :goto_0

    :sswitch_1
    move v0, v1

    goto :goto_0

    :cond_2
    iget-object v2, p0, Lcom/dchoc/hud/HUDSlot;->mItem:Lcom/dchoc/idead/items/Item;

    invoke-virtual {v2}, Lcom/dchoc/idead/items/Item;->getType()I

    move-result v2

    const/16 v3, 0x65

    if-ne v2, v3, :cond_4

    iget-object v2, p0, Lcom/dchoc/hud/HUDSlot;->mItem:Lcom/dchoc/idead/items/Item;

    invoke-virtual {v2}, Lcom/dchoc/idead/items/Item;->getCurrency()I

    move-result v2

    if-ne v2, v4, :cond_3

    iget-object v2, p0, Lcom/dchoc/hud/HUDSlot;->mItem:Lcom/dchoc/idead/items/Item;

    invoke-virtual {v2}, Lcom/dchoc/idead/items/Item;->getPrice()I

    move-result v2

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getFood()I

    move-result v3

    if-gt v2, v3, :cond_0

    :cond_3
    move v0, v1

    goto :goto_0

    :cond_4
    iget-object v2, p0, Lcom/dchoc/hud/HUDSlot;->mItem:Lcom/dchoc/idead/items/Item;

    invoke-virtual {v2}, Lcom/dchoc/idead/items/Item;->getType()I

    move-result v2

    const/16 v3, 0x777

    if-ne v2, v3, :cond_3

    iget-object v2, p0, Lcom/dchoc/hud/HUDSlot;->mItem:Lcom/dchoc/idead/items/Item;

    invoke-virtual {v2}, Lcom/dchoc/idead/items/Item;->isLockedByLevel()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getInventory()Lcom/dchoc/idead/player/Inventory;

    move-result-object v2

    iget-object v3, p0, Lcom/dchoc/hud/HUDSlot;->mItem:Lcom/dchoc/idead/items/Item;

    invoke-virtual {v2, v3}, Lcom/dchoc/idead/player/Inventory;->getItemCount(Lcom/dchoc/idead/items/Item;)I

    move-result v2

    if-nez v2, :cond_3

    goto :goto_0

    :sswitch_data_0
    .sparse-switch
        0x65 -> :sswitch_0
        0x773 -> :sswitch_1
    .end sparse-switch
.end method

.method private getSoundId()I
    .locals 3

    const/4 v0, -0x1

    const v1, 0x7f040013

    iget-boolean v2, p0, Lcom/dchoc/hud/HUDSlot;->mExternalButton:Z

    if-nez v2, :cond_0

    iget-object v2, p0, Lcom/dchoc/hud/HUDSlot;->mButton:Lcom/dchoc/hud/HUDButton;

    if-eqz v2, :cond_1

    iget-object v2, p0, Lcom/dchoc/hud/HUDSlot;->mButton:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v2}, Lcom/dchoc/hud/HUDButton;->isVisible()Z

    move-result v2

    if-eqz v2, :cond_1

    :cond_0
    iget-object v2, p0, Lcom/dchoc/hud/HUDSlot;->mItem:Lcom/dchoc/idead/items/Item;

    if-eqz v2, :cond_5

    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mItem:Lcom/dchoc/idead/items/Item;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/Item;->getType()I

    move-result v0

    packed-switch v0, :pswitch_data_0

    move v0, v1

    :cond_1
    :goto_0
    return v0

    :pswitch_0
    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getActiveAvatar()Lcom/dchoc/idead/player/AvatarDescription;

    move-result-object v2

    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mItem:Lcom/dchoc/idead/items/Item;

    check-cast v0, Lcom/dchoc/idead/items/AvatarItem;

    invoke-virtual {v2, v0}, Lcom/dchoc/idead/player/AvatarDescription;->isEquipped(Lcom/dchoc/idead/items/AvatarItem;)Z

    move-result v0

    if-eqz v0, :cond_2

    move v0, v1

    goto :goto_0

    :cond_2
    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getInventory()Lcom/dchoc/idead/player/Inventory;

    move-result-object v0

    iget-object v2, p0, Lcom/dchoc/hud/HUDSlot;->mItem:Lcom/dchoc/idead/items/Item;

    invoke-virtual {v0, v2}, Lcom/dchoc/idead/player/Inventory;->getItemCount(Lcom/dchoc/idead/items/Item;)I

    move-result v0

    if-gtz v0, :cond_3

    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mItem:Lcom/dchoc/idead/items/Item;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/Item;->getPrice()I

    move-result v0

    if-gtz v0, :cond_4

    :cond_3
    move v0, v1

    goto :goto_0

    :cond_4
    move v0, v1

    goto :goto_0

    :cond_5
    iget-object v2, p0, Lcom/dchoc/hud/HUDSlot;->mInAppProduct:Lcom/dchoc/toolkit/Product;

    if-eqz v2, :cond_6

    move v0, v1

    goto :goto_0

    :cond_6
    iget-object v1, p0, Lcom/dchoc/hud/HUDSlot;->mInventoryItem:Lcom/dchoc/idead/player/InventoryItem;

    if-eqz v1, :cond_1

    const v0, 0x7f040025

    goto :goto_0

    nop

    :pswitch_data_0
    .packed-switch 0x777
        :pswitch_0
    .end packed-switch
.end method

.method private getTextForButton()Ljava/lang/String;
    .locals 3

    const/16 v1, 0x68f

    const/16 v2, 0x86

    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mItem:Lcom/dchoc/idead/items/Item;

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mItem:Lcom/dchoc/idead/items/Item;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/Item;->getType()I

    move-result v0

    sparse-switch v0, :sswitch_data_0

    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mItem:Lcom/dchoc/idead/items/Item;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/Item;->getPrice()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    :goto_0
    return-object v0

    :sswitch_0
    const/16 v0, 0x627

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :sswitch_1
    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getActiveAvatar()Lcom/dchoc/idead/player/AvatarDescription;

    move-result-object v1

    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mItem:Lcom/dchoc/idead/items/Item;

    check-cast v0, Lcom/dchoc/idead/items/AvatarItem;

    invoke-virtual {v1, v0}, Lcom/dchoc/idead/player/AvatarDescription;->isEquipped(Lcom/dchoc/idead/items/AvatarItem;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {v2}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getInventory()Lcom/dchoc/idead/player/Inventory;

    move-result-object v0

    iget-object v1, p0, Lcom/dchoc/hud/HUDSlot;->mItem:Lcom/dchoc/idead/items/Item;

    invoke-virtual {v0, v1}, Lcom/dchoc/idead/player/Inventory;->getItemCount(Lcom/dchoc/idead/items/Item;)I

    move-result v0

    if-gtz v0, :cond_1

    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mItem:Lcom/dchoc/idead/items/Item;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/Item;->getPrice()I

    move-result v0

    if-gtz v0, :cond_2

    :cond_1
    invoke-static {v2}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_2
    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mItem:Lcom/dchoc/idead/items/Item;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/Item;->getPrice()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :sswitch_2
    const/16 v0, 0x85

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :sswitch_3
    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mItem:Lcom/dchoc/idead/items/Item;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/Item;->getID()I

    move-result v0

    const/16 v1, 0xbc1

    if-ne v0, v1, :cond_3

    const/16 v0, 0xb25

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_3
    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mItem:Lcom/dchoc/idead/items/Item;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/Item;->getPrice()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_4
    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mInAppProduct:Lcom/dchoc/toolkit/Product;

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mInAppProduct:Lcom/dchoc/toolkit/Product;

    invoke-virtual {v0}, Lcom/dchoc/toolkit/Product;->getDchocId()I

    move-result v0

    const/16 v1, 0x8

    if-ne v0, v1, :cond_5

    const-string v0, "Free"

    goto :goto_0

    :cond_5
    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mInAppProduct:Lcom/dchoc/toolkit/Product;

    invoke-virtual {v0}, Lcom/dchoc/toolkit/Product;->getPriceString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_6
    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mInventoryItem:Lcom/dchoc/idead/player/InventoryItem;

    if-eqz v0, :cond_8

    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mInventoryItem:Lcom/dchoc/idead/player/InventoryItem;

    invoke-virtual {v0}, Lcom/dchoc/idead/player/InventoryItem;->getItem()Lcom/dchoc/idead/items/Item;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/items/Item;->getType()I

    move-result v0

    sparse-switch v0, :sswitch_data_1

    invoke-static {v1}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_0

    :sswitch_4
    invoke-static {v2}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_0

    :sswitch_5
    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mInventoryItem:Lcom/dchoc/idead/player/InventoryItem;

    invoke-virtual {v0}, Lcom/dchoc/idead/player/InventoryItem;->getItem()Lcom/dchoc/idead/items/Item;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/items/CollectibleItem;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/CollectibleItem;->hasPackagedItems()Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0xa98

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_0

    :cond_7
    invoke-static {v1}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_0

    :cond_8
    const-string v0, ""

    goto/16 :goto_0

    :sswitch_data_0
    .sparse-switch
        0x65 -> :sswitch_3
        0x775 -> :sswitch_0
        0x777 -> :sswitch_1
        0xbbb -> :sswitch_2
    .end sparse-switch

    :sswitch_data_1
    .sparse-switch
        0x2f -> :sswitch_5
        0x773 -> :sswitch_4
    .end sparse-switch
.end method

.method private getVisibleForCompleteQuestToUnlock()Z
    .locals 4

    const/16 v3, 0x8

    const/4 v1, 0x0

    const/4 v0, 0x1

    iget-object v2, p0, Lcom/dchoc/hud/HUDSlot;->mInAppProduct:Lcom/dchoc/toolkit/Product;

    if-eqz v2, :cond_2

    sget-boolean v2, Lcom/dchoc/hud/HUDSlot;->googleButtonPressed:Z

    if-eqz v2, :cond_2

    iget-object v2, p0, Lcom/dchoc/hud/HUDSlot;->mInAppProduct:Lcom/dchoc/toolkit/Product;

    invoke-virtual {v2}, Lcom/dchoc/toolkit/Product;->getDchocId()I

    move-result v2

    if-eqz v2, :cond_0

    iget-object v2, p0, Lcom/dchoc/hud/HUDSlot;->mInAppProduct:Lcom/dchoc/toolkit/Product;

    invoke-virtual {v2}, Lcom/dchoc/toolkit/Product;->getDchocId()I

    move-result v2

    if-ne v2, v3, :cond_2

    :cond_0
    iget-object v2, p0, Lcom/dchoc/hud/HUDSlot;->mInAppProduct:Lcom/dchoc/toolkit/Product;

    invoke-virtual {v2}, Lcom/dchoc/toolkit/Product;->getDchocId()I

    move-result v2

    if-ne v2, v3, :cond_1

    iget-boolean v2, p0, Lcom/dchoc/hud/HUDSlot;->adsAvailable:Z

    if-eqz v2, :cond_1

    move v0, v1

    :cond_1
    :goto_0
    return v0

    :cond_2
    iget-object v2, p0, Lcom/dchoc/hud/HUDSlot;->mItem:Lcom/dchoc/idead/items/Item;

    if-eqz v2, :cond_3

    iget-object v2, p0, Lcom/dchoc/hud/HUDSlot;->mItem:Lcom/dchoc/idead/items/Item;

    invoke-virtual {v2}, Lcom/dchoc/idead/items/Item;->isLockedByMission()Z

    move-result v2

    if-nez v2, :cond_1

    :cond_3
    move v0, v1

    goto :goto_0
.end method

.method private getVisibleForLevelUpToUnlock()Z
    .locals 3

    const/4 v0, 0x0

    iget-object v1, p0, Lcom/dchoc/hud/HUDSlot;->mItem:Lcom/dchoc/idead/items/Item;

    if-nez v1, :cond_1

    :cond_0
    :goto_0
    return v0

    :cond_1
    iget-object v1, p0, Lcom/dchoc/hud/HUDSlot;->mItem:Lcom/dchoc/idead/items/Item;

    invoke-virtual {v1}, Lcom/dchoc/idead/items/Item;->getType()I

    move-result v1

    const/16 v2, 0x777

    if-ne v1, v2, :cond_2

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getInventory()Lcom/dchoc/idead/player/Inventory;

    move-result-object v1

    iget-object v2, p0, Lcom/dchoc/hud/HUDSlot;->mItem:Lcom/dchoc/idead/items/Item;

    invoke-virtual {v1, v2}, Lcom/dchoc/idead/player/Inventory;->getItemCount(Lcom/dchoc/idead/items/Item;)I

    move-result v1

    if-gtz v1, :cond_0

    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mItem:Lcom/dchoc/idead/items/Item;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/Item;->isLockedByLevel()Z

    move-result v0

    goto :goto_0

    :cond_2
    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mItem:Lcom/dchoc/idead/items/Item;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/Item;->isLockedByLevel()Z

    move-result v0

    goto :goto_0
.end method

.method private init()V
    .locals 11

    const/4 v10, 0x3

    const/16 v9, 0x8

    const/4 v8, 0x2

    const/4 v7, 0x1

    const/4 v2, 0x0

    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mItem:Lcom/dchoc/idead/items/Item;

    if-eqz v0, :cond_18

    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mItem:Lcom/dchoc/idead/items/Item;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/Item;->getType()I

    move-result v0

    const/16 v1, 0x777

    if-ne v0, v1, :cond_18

    sget-object v0, Lcom/dchoc/hud/HUDSlot;->smSlotForAvatarItem:Lcom/dchoc/spriteobject/SpriteObject;

    if-nez v0, :cond_0

    const v0, 0x13aa8

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    sput-object v0, Lcom/dchoc/hud/HUDSlot;->smSlotForAvatarItem:Lcom/dchoc/spriteobject/SpriteObject;

    :cond_0
    sget-object v0, Lcom/dchoc/hud/HUDSlot;->smSlotForAvatarItem:Lcom/dchoc/spriteobject/SpriteObject;

    iput-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mSlotCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    :goto_0
    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mSlotCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, v2}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v1

    iput v1, p0, Lcom/dchoc/hud/HUDSlot;->mWidth:I

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v0

    iput v0, p0, Lcom/dchoc/hud/HUDSlot;->mHeight:I

    new-instance v0, Lcom/dchoc/hud/SlotBackground;

    iget-object v1, p0, Lcom/dchoc/hud/HUDSlot;->mSlotCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v3, 0xf

    invoke-virtual {v1, v3}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    invoke-direct {v0, v1, p0}, Lcom/dchoc/hud/SlotBackground;-><init>(Lcom/dchoc/spriteobject/CollisionBox;Lcom/dchoc/hud/HUDObject;)V

    iput-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mBackground:Lcom/dchoc/hud/SlotBackground;

    new-instance v0, Lcom/dchoc/hud/HUDImage;

    invoke-direct {p0}, Lcom/dchoc/hud/HUDSlot;->getIconID()I

    move-result v1

    invoke-direct {v0, v1}, Lcom/dchoc/hud/HUDImage;-><init>(I)V

    iput-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mItemIcon:Lcom/dchoc/hud/HUDImage;

    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mItemIcon:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDImage;->setAnimationFrame(I)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mItem:Lcom/dchoc/idead/items/Item;

    if-eqz v0, :cond_1a

    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mItem:Lcom/dchoc/idead/items/Item;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/Item;->getType()I

    move-result v0

    const/16 v1, 0x777

    if-ne v0, v1, :cond_1a

    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mItemIcon:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDImage;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v3

    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mSlotCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v1, 0xc

    invoke-virtual {v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v4

    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mItemIcon:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0, v4}, Lcom/dchoc/hud/HUDImage;->setScaleBox(Lcom/dchoc/spriteobject/CollisionBox;)V

    if-eqz v3, :cond_29

    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mItemIcon:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDImage;->getScaleRatio()F

    move-result v0

    const/4 v1, 0x0

    cmpg-float v1, v0, v1

    if-gez v1, :cond_1

    const/high16 v0, 0x3f800000    # 1.0f

    :cond_1
    invoke-virtual {v3}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v1

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v5

    div-int/lit8 v5, v5, 0x2

    add-int/2addr v1, v5

    int-to-float v1, v1

    mul-float/2addr v1, v0

    float-to-int v1, v1

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v5

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v3

    div-int/lit8 v3, v3, 0x2

    add-int/2addr v3, v5

    int-to-float v3, v3

    mul-float/2addr v0, v3

    float-to-int v0, v0

    move v3, v1

    move v1, v0

    :goto_1
    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mItemIcon:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v4}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v5

    invoke-virtual {v4}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v6

    div-int/lit8 v6, v6, 0x2

    add-int/2addr v5, v6

    sub-int/2addr v5, v3

    invoke-virtual {v4}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v6

    invoke-virtual {v4}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v4

    div-int/lit8 v4, v4, 0x2

    add-int/2addr v4, v6

    sub-int/2addr v4, v1

    invoke-virtual {v0, v5, v4}, Lcom/dchoc/hud/HUDImage;->setPosition(II)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mItem:Lcom/dchoc/idead/items/Item;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/Item;->getID()I

    move-result v0

    const/16 v4, 0x14

    if-eq v0, v4, :cond_2

    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mItem:Lcom/dchoc/idead/items/Item;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/Item;->getID()I

    move-result v0

    const/16 v4, 0x1d

    if-eq v0, v4, :cond_2

    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mItem:Lcom/dchoc/idead/items/Item;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/Item;->getSubType()I

    move-result v0

    const/16 v4, 0x847

    if-eq v0, v4, :cond_2

    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mItem:Lcom/dchoc/idead/items/Item;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/Item;->getSubType()I

    move-result v0

    const/16 v4, 0x845

    if-eq v0, v4, :cond_2

    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mItem:Lcom/dchoc/idead/items/Item;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/Item;->getSubType()I

    move-result v0

    const/16 v4, 0x846

    if-eq v0, v4, :cond_2

    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mItem:Lcom/dchoc/idead/items/Item;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/Item;->getSubType()I

    move-result v0

    const/16 v4, 0x84c

    if-eq v0, v4, :cond_2

    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mItem:Lcom/dchoc/idead/items/Item;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/Item;->getSubType()I

    move-result v0

    const/16 v4, 0x84d

    if-ne v0, v4, :cond_4

    :cond_2
    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mItem:Lcom/dchoc/idead/items/Item;

    check-cast v0, Lcom/dchoc/idead/items/AvatarItem;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/AvatarItem;->getGender()I

    move-result v0

    sparse-switch v0, :sswitch_data_0

    :goto_2
    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mAdditionalIcon:Lcom/dchoc/hud/HUDImage;

    if-eqz v0, :cond_4

    if-nez v3, :cond_3

    if-nez v1, :cond_3

    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mAdditionalIcon:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDImage;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v1

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v3

    div-int/lit8 v3, v3, 0x2

    add-int/2addr v3, v1

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v1

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    add-int/2addr v1, v0

    :cond_3
    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mSlotCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v4, 0xc

    invoke-virtual {v0, v4}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    iget-object v4, p0, Lcom/dchoc/hud/HUDSlot;->mAdditionalIcon:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v5

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v6

    div-int/lit8 v6, v6, 0x2

    add-int/2addr v5, v6

    sub-int v3, v5, v3

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v5

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    add-int/2addr v0, v5

    sub-int/2addr v0, v1

    invoke-virtual {v4, v3, v0}, Lcom/dchoc/hud/HUDImage;->setPosition(II)V

    :cond_4
    :goto_3
    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mInAppProduct:Lcom/dchoc/toolkit/Product;

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mInAppProduct:Lcom/dchoc/toolkit/Product;

    invoke-virtual {v0}, Lcom/dchoc/toolkit/Product;->getDchocId()I

    move-result v0

    if-ne v0, v9, :cond_5

    const/16 v0, 0x16

    invoke-static {v0}, Lcom/dchoc/hud/WindowManager;->getWindow(I)Lcom/dchoc/windows/Window;

    move-result-object v0

    check-cast v0, Lcom/dchoc/windows/WindowMarket;

    iget-boolean v0, v0, Lcom/dchoc/windows/WindowMarket;->flurryAdsAvailable:Z

    iput-boolean v0, p0, Lcom/dchoc/hud/HUDSlot;->adsAvailable:Z

    :cond_5
    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mInAppProduct:Lcom/dchoc/toolkit/Product;

    if-eqz v0, :cond_9

    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mInAppProduct:Lcom/dchoc/toolkit/Product;

    invoke-virtual {v0}, Lcom/dchoc/toolkit/Product;->getDchocId()I

    move-result v0

    if-le v0, v7, :cond_9

    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mInAppProduct:Lcom/dchoc/toolkit/Product;

    invoke-virtual {v0}, Lcom/dchoc/toolkit/Product;->getDchocId()I

    move-result v0

    if-ge v0, v9, :cond_9

    new-instance v0, Lcom/dchoc/hud/HUDImage;

    const v1, 0x13df1

    invoke-direct {v0, v1}, Lcom/dchoc/hud/HUDImage;-><init>(I)V

    iput-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mSaleIcon:Lcom/dchoc/hud/HUDImage;

    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mSaleIcon:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDImage;->setAnimationFrame(I)V

    invoke-static {}, Lcom/dchoc/iphonewrappers/DeviceWrapper;->useHDGraphics()Z

    move-result v0

    if-nez v0, :cond_6

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v0

    const/16 v1, 0x1e0

    if-gt v0, v1, :cond_7

    :cond_6
    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mSaleIcon:Lcom/dchoc/hud/HUDImage;

    const/high16 v1, 0x3f400000    # 0.75f

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDImage;->setScaleRatio(F)V

    :cond_7
    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mSlotCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v1, 0x16

    invoke-virtual {v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    iget-object v1, p0, Lcom/dchoc/hud/HUDSlot;->mSaleIcon:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v3

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v4

    div-int/lit8 v4, v4, 0x2

    add-int/2addr v3, v4

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v4

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    add-int/2addr v0, v4

    invoke-virtual {v1, v3, v0}, Lcom/dchoc/hud/HUDImage;->setPosition(II)V

    new-instance v0, Lcom/dchoc/hud/HUDImage;

    const v1, 0x13df5

    invoke-direct {v0, v1}, Lcom/dchoc/hud/HUDImage;-><init>(I)V

    iput-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mStrikeOutIcon:Lcom/dchoc/hud/HUDImage;

    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mStrikeOutIcon:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDImage;->setAnimationFrame(I)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mSlotCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v1, 0x15

    invoke-virtual {v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    iget-object v1, p0, Lcom/dchoc/hud/HUDSlot;->mStrikeOutIcon:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v3

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v4

    div-int/lit8 v4, v4, 0x5

    add-int/2addr v3, v4

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v4

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v5

    mul-int/lit8 v5, v5, 0x3

    add-int/2addr v4, v5

    invoke-virtual {v1, v3, v4}, Lcom/dchoc/hud/HUDImage;->setPosition(II)V

    invoke-static {}, Lcom/dchoc/iphonewrappers/DeviceWrapper;->useHDGraphics()Z

    move-result v1

    if-nez v1, :cond_8

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v1

    const/16 v3, 0x1e0

    if-gt v1, v3, :cond_9

    :cond_8
    iget-object v1, p0, Lcom/dchoc/hud/HUDSlot;->mStrikeOutIcon:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v3

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v4

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v0

    mul-int/lit8 v0, v0, 0x3

    add-int/2addr v0, v4

    invoke-virtual {v1, v3, v0}, Lcom/dchoc/hud/HUDImage;->setPosition(II)V

    :cond_9
    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mInAppProduct:Lcom/dchoc/toolkit/Product;

    if-eqz v0, :cond_e

    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mInAppProduct:Lcom/dchoc/toolkit/Product;

    invoke-virtual {v0}, Lcom/dchoc/toolkit/Product;->getDchocId()I

    move-result v0

    const/16 v1, 0xe

    if-eq v0, v1, :cond_a

    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mInAppProduct:Lcom/dchoc/toolkit/Product;

    invoke-virtual {v0}, Lcom/dchoc/toolkit/Product;->getDchocId()I

    move-result v0

    const/16 v1, 0xf

    if-ne v0, v1, :cond_e

    :cond_a
    new-instance v0, Lcom/dchoc/hud/HUDImage;

    const v1, 0x13de9

    invoke-direct {v0, v1}, Lcom/dchoc/hud/HUDImage;-><init>(I)V

    iput-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mSaleIcon:Lcom/dchoc/hud/HUDImage;

    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mSaleIcon:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDImage;->setAnimationFrame(I)V

    invoke-static {}, Lcom/dchoc/iphonewrappers/DeviceWrapper;->useHDGraphics()Z

    move-result v0

    if-nez v0, :cond_b

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v0

    const/16 v1, 0x1e0

    if-gt v0, v1, :cond_c

    :cond_b
    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mSaleIcon:Lcom/dchoc/hud/HUDImage;

    const/high16 v1, 0x3f400000    # 0.75f

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDImage;->setScaleRatio(F)V

    :cond_c
    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mSlotCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v1, 0x16

    invoke-virtual {v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    iget-object v1, p0, Lcom/dchoc/hud/HUDSlot;->mSaleIcon:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v3

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v4

    div-int/lit8 v4, v4, 0x2

    add-int/2addr v3, v4

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v4

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    add-int/2addr v0, v4

    invoke-virtual {v1, v3, v0}, Lcom/dchoc/hud/HUDImage;->setPosition(II)V

    new-instance v0, Lcom/dchoc/hud/HUDImage;

    const v1, 0x13df5

    invoke-direct {v0, v1}, Lcom/dchoc/hud/HUDImage;-><init>(I)V

    iput-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mStrikeOutIcon:Lcom/dchoc/hud/HUDImage;

    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mStrikeOutIcon:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDImage;->setAnimationFrame(I)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mSlotCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v1, 0x15

    invoke-virtual {v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    iget-object v1, p0, Lcom/dchoc/hud/HUDSlot;->mStrikeOutIcon:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v3

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v4

    div-int/lit8 v4, v4, 0x5

    add-int/2addr v3, v4

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v4

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v5

    mul-int/lit8 v5, v5, 0x3

    add-int/2addr v4, v5

    invoke-virtual {v1, v3, v4}, Lcom/dchoc/hud/HUDImage;->setPosition(II)V

    invoke-static {}, Lcom/dchoc/iphonewrappers/DeviceWrapper;->useHDGraphics()Z

    move-result v1

    if-nez v1, :cond_d

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v1

    const/16 v3, 0x1e0

    if-gt v1, v3, :cond_e

    :cond_d
    iget-object v1, p0, Lcom/dchoc/hud/HUDSlot;->mStrikeOutIcon:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v3

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v4

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v0

    mul-int/lit8 v0, v0, 0x3

    add-int/2addr v0, v4

    invoke-virtual {v1, v3, v0}, Lcom/dchoc/hud/HUDImage;->setPosition(II)V

    :cond_e
    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mItem:Lcom/dchoc/idead/items/Item;

    if-eqz v0, :cond_11

    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mItem:Lcom/dchoc/idead/items/Item;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/Item;->getID()I

    move-result v0

    const/16 v1, 0xacb

    if-ne v0, v1, :cond_11

    new-instance v0, Lcom/dchoc/hud/HUDImage;

    const v1, 0x13de9

    invoke-direct {v0, v1}, Lcom/dchoc/hud/HUDImage;-><init>(I)V

    iput-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mSaleIcon:Lcom/dchoc/hud/HUDImage;

    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mSaleIcon:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDImage;->setAnimationFrame(I)V

    invoke-static {}, Lcom/dchoc/iphonewrappers/DeviceWrapper;->useHDGraphics()Z

    move-result v0

    if-nez v0, :cond_f

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v0

    const/16 v1, 0x1e0

    if-gt v0, v1, :cond_10

    :cond_f
    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mSaleIcon:Lcom/dchoc/hud/HUDImage;

    const/high16 v1, 0x3f400000    # 0.75f

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDImage;->setScaleRatio(F)V

    :cond_10
    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mSlotCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v1, 0x16

    invoke-virtual {v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    iget-object v1, p0, Lcom/dchoc/hud/HUDSlot;->mSaleIcon:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v3

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v4

    div-int/lit8 v4, v4, 0x2

    add-int/2addr v3, v4

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v4

    add-int/lit8 v4, v4, -0xa

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    add-int/2addr v0, v4

    invoke-virtual {v1, v3, v0}, Lcom/dchoc/hud/HUDImage;->setPosition(II)V

    :cond_11
    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mInAppProduct:Lcom/dchoc/toolkit/Product;

    if-eqz v0, :cond_14

    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mInAppProduct:Lcom/dchoc/toolkit/Product;

    invoke-virtual {v0}, Lcom/dchoc/toolkit/Product;->getDchocId()I

    move-result v0

    if-ne v0, v9, :cond_14

    new-instance v0, Lcom/dchoc/hud/HUDImage;

    const v1, 0x13ded

    invoke-direct {v0, v1}, Lcom/dchoc/hud/HUDImage;-><init>(I)V

    iput-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mSaleIcon:Lcom/dchoc/hud/HUDImage;

    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mSaleIcon:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDImage;->setAnimationFrame(I)V

    invoke-static {}, Lcom/dchoc/iphonewrappers/DeviceWrapper;->useHDGraphics()Z

    move-result v0

    if-nez v0, :cond_12

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v0

    const/16 v1, 0x1e0

    if-gt v0, v1, :cond_13

    :cond_12
    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mSaleIcon:Lcom/dchoc/hud/HUDImage;

    const/high16 v1, 0x3f400000    # 0.75f

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDImage;->setScaleRatio(F)V

    :cond_13
    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mSlotCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v1, 0x16

    invoke-virtual {v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    iget-object v1, p0, Lcom/dchoc/hud/HUDSlot;->mSaleIcon:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v3

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v4

    div-int/lit8 v4, v4, 0x2

    add-int/2addr v3, v4

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v4

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    add-int/2addr v0, v4

    invoke-virtual {v1, v3, v0}, Lcom/dchoc/hud/HUDImage;->setPosition(II)V

    iget-boolean v0, p0, Lcom/dchoc/hud/HUDSlot;->adsAvailable:Z

    if-eqz v0, :cond_1b

    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mSaleIcon:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0, v7}, Lcom/dchoc/hud/HUDImage;->setVisible(Z)V

    :cond_14
    :goto_4
    iget-boolean v0, p0, Lcom/dchoc/hud/HUDSlot;->mDisableButton:Z

    if-nez v0, :cond_15

    new-instance v0, Lcom/dchoc/hud/HUDButton;

    const v1, 0x9858

    const/4 v3, 0x0

    const/4 v4, 0x4

    invoke-direct {v0, v1, v3, v4}, Lcom/dchoc/hud/HUDButton;-><init>(ILcom/dchoc/spriteobject/CollisionBox;I)V

    iput-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mButton:Lcom/dchoc/hud/HUDButton;

    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mItem:Lcom/dchoc/idead/items/Item;

    if-eqz v0, :cond_1c

    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mItem:Lcom/dchoc/idead/items/Item;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/Item;->getType()I

    move-result v0

    const/16 v1, 0x777

    if-ne v0, v1, :cond_1c

    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mButton:Lcom/dchoc/hud/HUDButton;

    iget-object v1, p0, Lcom/dchoc/hud/HUDSlot;->mSlotCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v3, 0x14

    invoke-virtual {v1, v3}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDButton;->setPosition(Lcom/dchoc/spriteobject/CollisionBox;)V

    :goto_5
    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mButton:Lcom/dchoc/hud/HUDButton;

    invoke-direct {p0}, Lcom/dchoc/hud/HUDSlot;->getIconForButton()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDButton;->setIcon(I)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mButton:Lcom/dchoc/hud/HUDButton;

    invoke-direct {p0}, Lcom/dchoc/hud/HUDSlot;->getTextForButton()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDButton;->setText(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mButton:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v0, v7, v7}, Lcom/dchoc/hud/HUDButton;->setInheritedClipping(ZZ)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mButton:Lcom/dchoc/hud/HUDButton;

    invoke-direct {p0}, Lcom/dchoc/hud/HUDSlot;->getButtonVisibility()Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDButton;->setVisible(Z)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mButton:Lcom/dchoc/hud/HUDButton;

    invoke-direct {p0}, Lcom/dchoc/hud/HUDSlot;->getIsButtonEnabled()Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDButton;->setEnabled(Z)V

    :cond_15
    new-instance v0, Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v1, p0, Lcom/dchoc/hud/HUDSlot;->mSlotCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v3, 0xa

    invoke-virtual {v1, v3}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/dchoc/hud/HUDAutoTextField;-><init>(Lcom/dchoc/spriteobject/CollisionBox;)V

    iput-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mTitle:Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mTitle:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v7}, Lcom/dchoc/hud/HUDAutoTextField;->setScaleToFit(Z)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mTitle:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v7, v2}, Lcom/dchoc/hud/HUDAutoTextField;->setCentered(ZZ)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mTitle:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v7}, Lcom/dchoc/hud/HUDAutoTextField;->setSplitUsingWidth(Z)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mTitle:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-direct {p0, v0, v8}, Lcom/dchoc/hud/HUDSlot;->applyTitleText(Lcom/dchoc/hud/HUDAutoTextField;I)V

    iget-boolean v0, p0, Lcom/dchoc/hud/HUDSlot;->mDisableDescription:Z

    if-nez v0, :cond_16

    new-instance v0, Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v1, p0, Lcom/dchoc/hud/HUDSlot;->mSlotCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v3, 0xd

    invoke-virtual {v1, v3}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/dchoc/hud/HUDAutoTextField;-><init>(Lcom/dchoc/spriteobject/CollisionBox;)V

    iput-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mDescription:Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mDescription:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v7, v7}, Lcom/dchoc/hud/HUDAutoTextField;->setCentered(ZZ)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mDescription:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v7}, Lcom/dchoc/hud/HUDAutoTextField;->setSplitUsingWidth(Z)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mDescription:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-direct {p0, v0, v10}, Lcom/dchoc/hud/HUDSlot;->applyDescriptionText(Lcom/dchoc/hud/HUDAutoTextField;I)V

    :cond_16
    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mSlotCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v1, 0xf

    invoke-virtual {v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    new-instance v1, Lcom/dchoc/hud/HUDAutoTextField;

    invoke-direct {v1, v2, v2, v2, v2}, Lcom/dchoc/hud/HUDAutoTextField;-><init>(IIII)V

    iput-object v1, p0, Lcom/dchoc/hud/HUDSlot;->mEquippedLabel:Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v1, p0, Lcom/dchoc/hud/HUDSlot;->mEquippedLabel:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-direct {p0, v1, v2}, Lcom/dchoc/hud/HUDSlot;->applyEquippedText(Lcom/dchoc/hud/HUDAutoTextField;I)V

    iget-object v1, p0, Lcom/dchoc/hud/HUDSlot;->mEquippedLabel:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v1}, Lcom/dchoc/hud/HUDAutoTextField;->resizeToFit()V

    iget-object v1, p0, Lcom/dchoc/hud/HUDSlot;->mEquippedLabel:Lcom/dchoc/hud/HUDAutoTextField;

    iget v3, p0, Lcom/dchoc/hud/HUDSlot;->mWidth:I

    iget-object v4, p0, Lcom/dchoc/hud/HUDSlot;->mEquippedLabel:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v4}, Lcom/dchoc/hud/HUDAutoTextField;->getWidth()I

    move-result v4

    sub-int/2addr v3, v4

    div-int/lit8 v3, v3, 0x2

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v4

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v0

    add-int/2addr v0, v4

    iget-object v4, p0, Lcom/dchoc/hud/HUDSlot;->mEquippedLabel:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v4}, Lcom/dchoc/hud/HUDAutoTextField;->getHeight()I

    move-result v4

    mul-int/lit8 v4, v4, 0x3

    div-int/lit8 v4, v4, 0x2

    sub-int/2addr v0, v4

    invoke-virtual {v1, v3, v0}, Lcom/dchoc/hud/HUDAutoTextField;->setPosition(II)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mSlotCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v1, 0xc

    invoke-virtual {v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    new-instance v1, Lcom/dchoc/hud/HUDAutoTextField;

    invoke-direct {v1, v2, v2, v2, v2}, Lcom/dchoc/hud/HUDAutoTextField;-><init>(IIII)V

    iput-object v1, p0, Lcom/dchoc/hud/HUDSlot;->mAmountLabel:Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v1, p0, Lcom/dchoc/hud/HUDSlot;->mAmountLabel:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-direct {p0, v1, v8}, Lcom/dchoc/hud/HUDSlot;->applyAmountText(Lcom/dchoc/hud/HUDAutoTextField;I)V

    iget-object v1, p0, Lcom/dchoc/hud/HUDSlot;->mAmountLabel:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v1}, Lcom/dchoc/hud/HUDAutoTextField;->resizeToFit()V

    iget-object v1, p0, Lcom/dchoc/hud/HUDSlot;->mAmountLabel:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v3

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v4

    add-int/2addr v3, v4

    iget-object v4, p0, Lcom/dchoc/hud/HUDSlot;->mAmountLabel:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v4}, Lcom/dchoc/hud/HUDAutoTextField;->getWidth()I

    move-result v4

    mul-int/lit8 v4, v4, 0x3

    div-int/lit8 v4, v4, 0x2

    sub-int/2addr v3, v4

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v4

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v0

    add-int/2addr v0, v4

    iget-object v4, p0, Lcom/dchoc/hud/HUDSlot;->mAmountLabel:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v4}, Lcom/dchoc/hud/HUDAutoTextField;->getHeight()I

    move-result v4

    div-int/lit8 v4, v4, 0x2

    sub-int/2addr v0, v4

    invoke-virtual {v1, v3, v0}, Lcom/dchoc/hud/HUDAutoTextField;->setPosition(II)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mItem:Lcom/dchoc/idead/items/Item;

    if-eqz v0, :cond_1d

    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mItem:Lcom/dchoc/idead/items/Item;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/Item;->getType()I

    move-result v0

    const/16 v1, 0x777

    if-ne v0, v1, :cond_1d

    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mSlotCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v1, 0xc

    invoke-virtual {v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    :goto_6
    new-instance v1, Lcom/dchoc/hud/HUDAutoTextField;

    invoke-direct {v1, v0}, Lcom/dchoc/hud/HUDAutoTextField;-><init>(Lcom/dchoc/spriteobject/CollisionBox;)V

    iput-object v1, p0, Lcom/dchoc/hud/HUDSlot;->mUnlockLabel:Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v1, p0, Lcom/dchoc/hud/HUDSlot;->mUnlockLabel:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v1, v0}, Lcom/dchoc/hud/HUDAutoTextField;->setPosition(Lcom/dchoc/spriteobject/CollisionBox;)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mUnlockLabel:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v7, v7}, Lcom/dchoc/hud/HUDAutoTextField;->setCentered(ZZ)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mUnlockLabel:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v7}, Lcom/dchoc/hud/HUDAutoTextField;->setSplitUsingWidth(Z)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mUnlockLabel:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v7}, Lcom/dchoc/hud/HUDAutoTextField;->setVisible(Z)V

    invoke-direct {p0}, Lcom/dchoc/hud/HUDSlot;->getVisibleForCompleteQuestToUnlock()Z

    move-result v0

    if-eqz v0, :cond_1e

    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mUnlockLabel:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-direct {p0, v0, v8}, Lcom/dchoc/hud/HUDSlot;->applyUnlockByMissionText(Lcom/dchoc/hud/HUDAutoTextField;I)V

    :goto_7
    invoke-direct {p0}, Lcom/dchoc/hud/HUDSlot;->getSoundId()I

    move-result v0

    iput v0, p0, Lcom/dchoc/hud/HUDSlot;->mSoundId:I

    iget-boolean v0, p0, Lcom/dchoc/hud/HUDSlot;->mDisableButton:Z

    if-eqz v0, :cond_20

    iget-boolean v0, p0, Lcom/dchoc/hud/HUDSlot;->mDisableDescription:Z

    if-eqz v0, :cond_20

    const/4 v0, 0x7

    new-array v0, v0, [Lcom/dchoc/hud/HUDObject;

    iget-object v1, p0, Lcom/dchoc/hud/HUDSlot;->mBackground:Lcom/dchoc/hud/SlotBackground;

    aput-object v1, v0, v2

    iget-object v1, p0, Lcom/dchoc/hud/HUDSlot;->mAdditionalIcon:Lcom/dchoc/hud/HUDImage;

    aput-object v1, v0, v7

    iget-object v1, p0, Lcom/dchoc/hud/HUDSlot;->mItemIcon:Lcom/dchoc/hud/HUDImage;

    aput-object v1, v0, v8

    iget-object v1, p0, Lcom/dchoc/hud/HUDSlot;->mTitle:Lcom/dchoc/hud/HUDAutoTextField;

    aput-object v1, v0, v10

    const/4 v1, 0x4

    iget-object v3, p0, Lcom/dchoc/hud/HUDSlot;->mEquippedLabel:Lcom/dchoc/hud/HUDAutoTextField;

    aput-object v3, v0, v1

    const/4 v1, 0x5

    iget-object v3, p0, Lcom/dchoc/hud/HUDSlot;->mAmountLabel:Lcom/dchoc/hud/HUDAutoTextField;

    aput-object v3, v0, v1

    const/4 v1, 0x6

    iget-object v3, p0, Lcom/dchoc/hud/HUDSlot;->mUnlockLabel:Lcom/dchoc/hud/HUDAutoTextField;

    aput-object v3, v0, v1

    iput-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mObjects:[Lcom/dchoc/hud/HUDObject;

    :goto_8
    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mObjects:[Lcom/dchoc/hud/HUDObject;

    array-length v0, v0

    if-ge v2, v0, :cond_28

    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mObjects:[Lcom/dchoc/hud/HUDObject;

    aget-object v0, v0, v2

    if-eqz v0, :cond_17

    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mObjects:[Lcom/dchoc/hud/HUDObject;

    aget-object v0, v0, v2

    invoke-virtual {v0, p0}, Lcom/dchoc/hud/HUDObject;->setParent(Lcom/dchoc/hud/HUDObject;)V

    :cond_17
    add-int/lit8 v2, v2, 0x1

    goto :goto_8

    :cond_18
    sget-object v0, Lcom/dchoc/hud/HUDSlot;->smSlotForItem:Lcom/dchoc/spriteobject/SpriteObject;

    if-nez v0, :cond_19

    const v0, 0x139f8

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    sput-object v0, Lcom/dchoc/hud/HUDSlot;->smSlotForItem:Lcom/dchoc/spriteobject/SpriteObject;

    :cond_19
    sget-object v0, Lcom/dchoc/hud/HUDSlot;->smSlotForItem:Lcom/dchoc/spriteobject/SpriteObject;

    iput-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mSlotCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    goto/16 :goto_0

    :sswitch_0
    new-instance v0, Lcom/dchoc/hud/HUDImage;

    const v4, 0x10b22

    invoke-direct {v0, v4}, Lcom/dchoc/hud/HUDImage;-><init>(I)V

    iput-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mAdditionalIcon:Lcom/dchoc/hud/HUDImage;

    goto/16 :goto_2

    :sswitch_1
    new-instance v0, Lcom/dchoc/hud/HUDImage;

    const v4, 0x13a78

    invoke-direct {v0, v4}, Lcom/dchoc/hud/HUDImage;-><init>(I)V

    iput-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mAdditionalIcon:Lcom/dchoc/hud/HUDImage;

    goto/16 :goto_2

    :sswitch_2
    new-instance v0, Lcom/dchoc/hud/HUDImage;

    const v4, 0x13a7c

    invoke-direct {v0, v4}, Lcom/dchoc/hud/HUDImage;-><init>(I)V

    iput-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mAdditionalIcon:Lcom/dchoc/hud/HUDImage;

    goto/16 :goto_2

    :cond_1a
    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mSlotCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v1, 0xc

    invoke-virtual {v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    iget-object v1, p0, Lcom/dchoc/hud/HUDSlot;->mItemIcon:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v3

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v4

    div-int/lit8 v4, v4, 0x2

    add-int/2addr v3, v4

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v4

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    add-int/2addr v0, v4

    invoke-virtual {v1, v3, v0}, Lcom/dchoc/hud/HUDImage;->setPosition(II)V

    goto/16 :goto_3

    :cond_1b
    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mSaleIcon:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDImage;->setVisible(Z)V

    goto/16 :goto_4

    :cond_1c
    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mSlotCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v1, 0xf

    invoke-virtual {v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    iget-object v1, p0, Lcom/dchoc/hud/HUDSlot;->mButton:Lcom/dchoc/hud/HUDButton;

    iget v3, p0, Lcom/dchoc/hud/HUDSlot;->mWidth:I

    iget-object v4, p0, Lcom/dchoc/hud/HUDSlot;->mButton:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v4}, Lcom/dchoc/hud/HUDButton;->getWidth()I

    move-result v4

    sub-int/2addr v3, v4

    div-int/lit8 v3, v3, 0x2

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v4

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v0

    add-int/2addr v0, v4

    iget-object v4, p0, Lcom/dchoc/hud/HUDSlot;->mButton:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v4}, Lcom/dchoc/hud/HUDButton;->getHeight()I

    move-result v4

    div-int/lit8 v4, v4, 0x2

    sub-int/2addr v0, v4

    invoke-virtual {v1, v3, v0}, Lcom/dchoc/hud/HUDButton;->setPosition(II)V

    goto/16 :goto_5

    :cond_1d
    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mSlotCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v1, 0xc

    invoke-virtual {v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    goto/16 :goto_6

    :cond_1e
    invoke-direct {p0}, Lcom/dchoc/hud/HUDSlot;->getVisibleForLevelUpToUnlock()Z

    move-result v0

    if-eqz v0, :cond_1f

    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mUnlockLabel:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-direct {p0, v0, v8}, Lcom/dchoc/hud/HUDSlot;->applyUnlockByLevelText(Lcom/dchoc/hud/HUDAutoTextField;I)V

    goto/16 :goto_7

    :cond_1f
    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mUnlockLabel:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDAutoTextField;->setVisible(Z)V

    goto/16 :goto_7

    :cond_20
    iget-boolean v0, p0, Lcom/dchoc/hud/HUDSlot;->mDisableButton:Z

    if-eqz v0, :cond_21

    new-array v0, v9, [Lcom/dchoc/hud/HUDObject;

    iget-object v1, p0, Lcom/dchoc/hud/HUDSlot;->mBackground:Lcom/dchoc/hud/SlotBackground;

    aput-object v1, v0, v2

    iget-object v1, p0, Lcom/dchoc/hud/HUDSlot;->mAdditionalIcon:Lcom/dchoc/hud/HUDImage;

    aput-object v1, v0, v7

    iget-object v1, p0, Lcom/dchoc/hud/HUDSlot;->mItemIcon:Lcom/dchoc/hud/HUDImage;

    aput-object v1, v0, v8

    iget-object v1, p0, Lcom/dchoc/hud/HUDSlot;->mTitle:Lcom/dchoc/hud/HUDAutoTextField;

    aput-object v1, v0, v10

    const/4 v1, 0x4

    iget-object v3, p0, Lcom/dchoc/hud/HUDSlot;->mDescription:Lcom/dchoc/hud/HUDAutoTextField;

    aput-object v3, v0, v1

    const/4 v1, 0x5

    iget-object v3, p0, Lcom/dchoc/hud/HUDSlot;->mEquippedLabel:Lcom/dchoc/hud/HUDAutoTextField;

    aput-object v3, v0, v1

    const/4 v1, 0x6

    iget-object v3, p0, Lcom/dchoc/hud/HUDSlot;->mAmountLabel:Lcom/dchoc/hud/HUDAutoTextField;

    aput-object v3, v0, v1

    const/4 v1, 0x7

    iget-object v3, p0, Lcom/dchoc/hud/HUDSlot;->mUnlockLabel:Lcom/dchoc/hud/HUDAutoTextField;

    aput-object v3, v0, v1

    iput-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mObjects:[Lcom/dchoc/hud/HUDObject;

    goto/16 :goto_8

    :cond_21
    iget-boolean v0, p0, Lcom/dchoc/hud/HUDSlot;->mDisableDescription:Z

    if-eqz v0, :cond_22

    new-array v0, v9, [Lcom/dchoc/hud/HUDObject;

    iget-object v1, p0, Lcom/dchoc/hud/HUDSlot;->mBackground:Lcom/dchoc/hud/SlotBackground;

    aput-object v1, v0, v2

    iget-object v1, p0, Lcom/dchoc/hud/HUDSlot;->mAdditionalIcon:Lcom/dchoc/hud/HUDImage;

    aput-object v1, v0, v7

    iget-object v1, p0, Lcom/dchoc/hud/HUDSlot;->mItemIcon:Lcom/dchoc/hud/HUDImage;

    aput-object v1, v0, v8

    iget-object v1, p0, Lcom/dchoc/hud/HUDSlot;->mButton:Lcom/dchoc/hud/HUDButton;

    aput-object v1, v0, v10

    const/4 v1, 0x4

    iget-object v3, p0, Lcom/dchoc/hud/HUDSlot;->mTitle:Lcom/dchoc/hud/HUDAutoTextField;

    aput-object v3, v0, v1

    const/4 v1, 0x5

    iget-object v3, p0, Lcom/dchoc/hud/HUDSlot;->mEquippedLabel:Lcom/dchoc/hud/HUDAutoTextField;

    aput-object v3, v0, v1

    const/4 v1, 0x6

    iget-object v3, p0, Lcom/dchoc/hud/HUDSlot;->mAmountLabel:Lcom/dchoc/hud/HUDAutoTextField;

    aput-object v3, v0, v1

    const/4 v1, 0x7

    iget-object v3, p0, Lcom/dchoc/hud/HUDSlot;->mUnlockLabel:Lcom/dchoc/hud/HUDAutoTextField;

    aput-object v3, v0, v1

    iput-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mObjects:[Lcom/dchoc/hud/HUDObject;

    goto/16 :goto_8

    :cond_22
    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mInAppProduct:Lcom/dchoc/toolkit/Product;

    if-eqz v0, :cond_24

    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mInAppProduct:Lcom/dchoc/toolkit/Product;

    invoke-virtual {v0}, Lcom/dchoc/toolkit/Product;->getDchocId()I

    move-result v0

    if-le v0, v7, :cond_23

    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mInAppProduct:Lcom/dchoc/toolkit/Product;

    invoke-virtual {v0}, Lcom/dchoc/toolkit/Product;->getDchocId()I

    move-result v0

    if-lt v0, v9, :cond_25

    :cond_23
    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mInAppProduct:Lcom/dchoc/toolkit/Product;

    invoke-virtual {v0}, Lcom/dchoc/toolkit/Product;->getDchocId()I

    move-result v0

    const/16 v1, 0xe

    if-eq v0, v1, :cond_25

    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mInAppProduct:Lcom/dchoc/toolkit/Product;

    invoke-virtual {v0}, Lcom/dchoc/toolkit/Product;->getDchocId()I

    move-result v0

    const/16 v1, 0xf

    if-eq v0, v1, :cond_25

    :cond_24
    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mItem:Lcom/dchoc/idead/items/Item;

    if-eqz v0, :cond_26

    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mItem:Lcom/dchoc/idead/items/Item;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/Item;->getID()I

    move-result v0

    const/16 v1, 0xacb

    if-ne v0, v1, :cond_26

    :cond_25
    const/16 v0, 0xb

    new-array v0, v0, [Lcom/dchoc/hud/HUDObject;

    iget-object v1, p0, Lcom/dchoc/hud/HUDSlot;->mBackground:Lcom/dchoc/hud/SlotBackground;

    aput-object v1, v0, v2

    iget-object v1, p0, Lcom/dchoc/hud/HUDSlot;->mAdditionalIcon:Lcom/dchoc/hud/HUDImage;

    aput-object v1, v0, v7

    iget-object v1, p0, Lcom/dchoc/hud/HUDSlot;->mItemIcon:Lcom/dchoc/hud/HUDImage;

    aput-object v1, v0, v8

    iget-object v1, p0, Lcom/dchoc/hud/HUDSlot;->mButton:Lcom/dchoc/hud/HUDButton;

    aput-object v1, v0, v10

    const/4 v1, 0x4

    iget-object v3, p0, Lcom/dchoc/hud/HUDSlot;->mTitle:Lcom/dchoc/hud/HUDAutoTextField;

    aput-object v3, v0, v1

    const/4 v1, 0x5

    iget-object v3, p0, Lcom/dchoc/hud/HUDSlot;->mDescription:Lcom/dchoc/hud/HUDAutoTextField;

    aput-object v3, v0, v1

    const/4 v1, 0x6

    iget-object v3, p0, Lcom/dchoc/hud/HUDSlot;->mEquippedLabel:Lcom/dchoc/hud/HUDAutoTextField;

    aput-object v3, v0, v1

    const/4 v1, 0x7

    iget-object v3, p0, Lcom/dchoc/hud/HUDSlot;->mAmountLabel:Lcom/dchoc/hud/HUDAutoTextField;

    aput-object v3, v0, v1

    iget-object v1, p0, Lcom/dchoc/hud/HUDSlot;->mUnlockLabel:Lcom/dchoc/hud/HUDAutoTextField;

    aput-object v1, v0, v9

    const/16 v1, 0x9

    iget-object v3, p0, Lcom/dchoc/hud/HUDSlot;->mSaleIcon:Lcom/dchoc/hud/HUDImage;

    aput-object v3, v0, v1

    const/16 v1, 0xa

    iget-object v3, p0, Lcom/dchoc/hud/HUDSlot;->mStrikeOutIcon:Lcom/dchoc/hud/HUDImage;

    aput-object v3, v0, v1

    iput-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mObjects:[Lcom/dchoc/hud/HUDObject;

    goto/16 :goto_8

    :cond_26
    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mInAppProduct:Lcom/dchoc/toolkit/Product;

    if-eqz v0, :cond_27

    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mInAppProduct:Lcom/dchoc/toolkit/Product;

    invoke-virtual {v0}, Lcom/dchoc/toolkit/Product;->getDchocId()I

    move-result v0

    if-ne v0, v9, :cond_27

    const/16 v0, 0xa

    new-array v0, v0, [Lcom/dchoc/hud/HUDObject;

    iget-object v1, p0, Lcom/dchoc/hud/HUDSlot;->mBackground:Lcom/dchoc/hud/SlotBackground;

    aput-object v1, v0, v2

    iget-object v1, p0, Lcom/dchoc/hud/HUDSlot;->mAdditionalIcon:Lcom/dchoc/hud/HUDImage;

    aput-object v1, v0, v7

    iget-object v1, p0, Lcom/dchoc/hud/HUDSlot;->mItemIcon:Lcom/dchoc/hud/HUDImage;

    aput-object v1, v0, v8

    iget-object v1, p0, Lcom/dchoc/hud/HUDSlot;->mButton:Lcom/dchoc/hud/HUDButton;

    aput-object v1, v0, v10

    const/4 v1, 0x4

    iget-object v3, p0, Lcom/dchoc/hud/HUDSlot;->mTitle:Lcom/dchoc/hud/HUDAutoTextField;

    aput-object v3, v0, v1

    const/4 v1, 0x5

    iget-object v3, p0, Lcom/dchoc/hud/HUDSlot;->mDescription:Lcom/dchoc/hud/HUDAutoTextField;

    aput-object v3, v0, v1

    const/4 v1, 0x6

    iget-object v3, p0, Lcom/dchoc/hud/HUDSlot;->mEquippedLabel:Lcom/dchoc/hud/HUDAutoTextField;

    aput-object v3, v0, v1

    const/4 v1, 0x7

    iget-object v3, p0, Lcom/dchoc/hud/HUDSlot;->mAmountLabel:Lcom/dchoc/hud/HUDAutoTextField;

    aput-object v3, v0, v1

    iget-object v1, p0, Lcom/dchoc/hud/HUDSlot;->mUnlockLabel:Lcom/dchoc/hud/HUDAutoTextField;

    aput-object v1, v0, v9

    const/16 v1, 0x9

    iget-object v3, p0, Lcom/dchoc/hud/HUDSlot;->mSaleIcon:Lcom/dchoc/hud/HUDImage;

    aput-object v3, v0, v1

    iput-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mObjects:[Lcom/dchoc/hud/HUDObject;

    goto/16 :goto_8

    :cond_27
    const/16 v0, 0x9

    new-array v0, v0, [Lcom/dchoc/hud/HUDObject;

    iget-object v1, p0, Lcom/dchoc/hud/HUDSlot;->mBackground:Lcom/dchoc/hud/SlotBackground;

    aput-object v1, v0, v2

    iget-object v1, p0, Lcom/dchoc/hud/HUDSlot;->mAdditionalIcon:Lcom/dchoc/hud/HUDImage;

    aput-object v1, v0, v7

    iget-object v1, p0, Lcom/dchoc/hud/HUDSlot;->mItemIcon:Lcom/dchoc/hud/HUDImage;

    aput-object v1, v0, v8

    iget-object v1, p0, Lcom/dchoc/hud/HUDSlot;->mButton:Lcom/dchoc/hud/HUDButton;

    aput-object v1, v0, v10

    const/4 v1, 0x4

    iget-object v3, p0, Lcom/dchoc/hud/HUDSlot;->mTitle:Lcom/dchoc/hud/HUDAutoTextField;

    aput-object v3, v0, v1

    const/4 v1, 0x5

    iget-object v3, p0, Lcom/dchoc/hud/HUDSlot;->mDescription:Lcom/dchoc/hud/HUDAutoTextField;

    aput-object v3, v0, v1

    const/4 v1, 0x6

    iget-object v3, p0, Lcom/dchoc/hud/HUDSlot;->mEquippedLabel:Lcom/dchoc/hud/HUDAutoTextField;

    aput-object v3, v0, v1

    const/4 v1, 0x7

    iget-object v3, p0, Lcom/dchoc/hud/HUDSlot;->mAmountLabel:Lcom/dchoc/hud/HUDAutoTextField;

    aput-object v3, v0, v1

    iget-object v1, p0, Lcom/dchoc/hud/HUDSlot;->mUnlockLabel:Lcom/dchoc/hud/HUDAutoTextField;

    aput-object v1, v0, v9

    iput-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mObjects:[Lcom/dchoc/hud/HUDObject;

    goto/16 :goto_8

    :cond_28
    return-void

    :cond_29
    move v1, v2

    move v3, v2

    goto/16 :goto_1

    :sswitch_data_0
    .sparse-switch
        0x2b -> :sswitch_2
        0x781 -> :sswitch_0
        0x782 -> :sswitch_1
    .end sparse-switch
.end method


# virtual methods
.method public callback(I)V
    .locals 2

    const v0, 0x9858

    if-ne p1, v0, :cond_1

    invoke-direct {p0}, Lcom/dchoc/hud/HUDSlot;->doAction()V

    iget v0, p0, Lcom/dchoc/hud/HUDSlot;->mSoundId:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    iget v0, p0, Lcom/dchoc/hud/HUDSlot;->mSoundId:I

    invoke-static {v0}, Lcom/dchoc/iphonewrappers/iWrapper;->playSoundFx(I)V

    :cond_0
    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mParent:Lcom/dchoc/hud/HUDObject;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mParent:Lcom/dchoc/hud/HUDObject;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDObject;->getType()B

    move-result v0

    sparse-switch v0, :sswitch_data_0

    :cond_1
    :goto_0
    :sswitch_0
    return-void

    :sswitch_1
    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mParent:Lcom/dchoc/hud/HUDObject;

    check-cast v0, Lcom/dchoc/hud/HUDSetOfSlots;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDSetOfSlots;->getParentTouchArea()Lcom/dchoc/hud/HUDTouchArea;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDTouchArea;->refresh()V

    goto :goto_0

    :sswitch_data_0
    .sparse-switch
        0x3 -> :sswitch_1
        0xa -> :sswitch_0
    .end sparse-switch
.end method

.method public disableButton(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/dchoc/hud/HUDSlot;->mDisableButton:Z

    return-void
.end method

.method public disableDescription(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/dchoc/hud/HUDSlot;->mDisableDescription:Z

    return-void
.end method

.method public draw()V
    .locals 2

    const/4 v0, 0x0

    invoke-virtual {p0}, Lcom/dchoc/hud/HUDSlot;->isVisible()Z

    move-result v1

    if-nez v1, :cond_0

    :goto_0
    return-void

    :cond_0
    iget-object v1, p0, Lcom/dchoc/hud/HUDSlot;->mUnlockLabel:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v1}, Lcom/dchoc/hud/HUDAutoTextField;->isVisible()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-static {}, Lcom/dchoc/opengl/OGL;->pushParameters()Lcom/dchoc/opengl/OGLParameters;

    const v1, 0x33808080

    invoke-static {v1}, Lcom/dchoc/opengl/OGL;->setColorModification(I)V

    iget-object v1, p0, Lcom/dchoc/hud/HUDSlot;->mObjects:[Lcom/dchoc/hud/HUDObject;

    aget-object v0, v1, v0

    check-cast v0, Lcom/dchoc/hud/SlotBackground;

    invoke-virtual {v0}, Lcom/dchoc/hud/SlotBackground;->drawAlpha()V

    const/4 v0, 0x1

    :goto_1
    iget-object v1, p0, Lcom/dchoc/hud/HUDSlot;->mObjects:[Lcom/dchoc/hud/HUDObject;

    array-length v1, v1

    add-int/lit8 v1, v1, -0x2

    if-ge v0, v1, :cond_2

    iget-object v1, p0, Lcom/dchoc/hud/HUDSlot;->mObjects:[Lcom/dchoc/hud/HUDObject;

    aget-object v1, v1, v0

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/dchoc/hud/HUDSlot;->mObjects:[Lcom/dchoc/hud/HUDObject;

    aget-object v1, v1, v0

    invoke-virtual {v1}, Lcom/dchoc/hud/HUDObject;->draw()V

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_2
    invoke-static {}, Lcom/dchoc/opengl/OGL;->popParameters()V

    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mObjects:[Lcom/dchoc/hud/HUDObject;

    iget-object v1, p0, Lcom/dchoc/hud/HUDSlot;->mObjects:[Lcom/dchoc/hud/HUDObject;

    array-length v1, v1

    add-int/lit8 v1, v1, -0x2

    aget-object v0, v0, v1

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDObject;->draw()V

    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mObjects:[Lcom/dchoc/hud/HUDObject;

    iget-object v1, p0, Lcom/dchoc/hud/HUDSlot;->mObjects:[Lcom/dchoc/hud/HUDObject;

    array-length v1, v1

    add-int/lit8 v1, v1, -0x1

    aget-object v0, v0, v1

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDObject;->draw()V

    :cond_3
    invoke-virtual {p0}, Lcom/dchoc/hud/HUDSlot;->drawDebug()V

    goto :goto_0

    :cond_4
    :goto_2
    iget-object v1, p0, Lcom/dchoc/hud/HUDSlot;->mObjects:[Lcom/dchoc/hud/HUDObject;

    array-length v1, v1

    if-ge v0, v1, :cond_3

    iget-object v1, p0, Lcom/dchoc/hud/HUDSlot;->mObjects:[Lcom/dchoc/hud/HUDObject;

    aget-object v1, v1, v0

    if-eqz v1, :cond_5

    iget-object v1, p0, Lcom/dchoc/hud/HUDSlot;->mObjects:[Lcom/dchoc/hud/HUDObject;

    aget-object v1, v1, v0

    invoke-virtual {v1}, Lcom/dchoc/hud/HUDObject;->draw()V

    :cond_5
    add-int/lit8 v0, v0, 0x1

    goto :goto_2
.end method

.method public getButton()Lcom/dchoc/hud/HUDButton;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mButton:Lcom/dchoc/hud/HUDButton;

    return-object v0
.end method

.method public init(Ljava/lang/Object;Lcom/dchoc/hud/HUDObject;)V
    .locals 5

    const/4 v2, 0x1

    const/4 v1, 0x0

    const/4 v0, -0x1

    instance-of v3, p1, Lcom/dchoc/toolkit/Product;

    if-eqz v3, :cond_1

    move v0, v1

    :cond_0
    :goto_0
    packed-switch v0, :pswitch_data_0

    :goto_1
    invoke-virtual {p0, p2}, Lcom/dchoc/hud/HUDSlot;->setParent(Lcom/dchoc/hud/HUDObject;)V

    invoke-direct {p0}, Lcom/dchoc/hud/HUDSlot;->init()V

    return-void

    :cond_1
    instance-of v3, p1, Lcom/dchoc/idead/items/Item;

    if-eqz v3, :cond_2

    move v0, v2

    goto :goto_0

    :cond_2
    instance-of v3, p1, Lcom/dchoc/idead/player/InventoryItem;

    if-eqz v3, :cond_0

    const/4 v0, 0x2

    goto :goto_0

    :pswitch_0
    check-cast p1, Lcom/dchoc/toolkit/Product;

    iput-object p1, p0, Lcom/dchoc/hud/HUDSlot;->mInAppProduct:Lcom/dchoc/toolkit/Product;

    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mInAppProduct:Lcom/dchoc/toolkit/Product;

    invoke-virtual {v0}, Lcom/dchoc/toolkit/Product;->getDchocId()I

    move-result v0

    invoke-static {v0}, Lcom/dchoc/windows/WindowMarket;->isCashProduct(I)Z

    move-result v0

    if-eqz v0, :cond_3

    new-instance v0, Lcom/dchoc/idead/tracking/BuyCurrencyEvent;

    iget-object v2, p0, Lcom/dchoc/hud/HUDSlot;->mInAppProduct:Lcom/dchoc/toolkit/Product;

    invoke-virtual {v2}, Lcom/dchoc/toolkit/Product;->getThirdPartyId()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/dchoc/hud/HUDSlot;->mInAppProduct:Lcom/dchoc/toolkit/Product;

    invoke-virtual {v3}, Lcom/dchoc/toolkit/Product;->getDchocId()I

    move-result v3

    invoke-static {v3}, Lcom/dchoc/windows/WindowMarket;->getProductAmount(I)I

    move-result v3

    iget-object v4, p0, Lcom/dchoc/hud/HUDSlot;->mInAppProduct:Lcom/dchoc/toolkit/Product;

    invoke-virtual {v4}, Lcom/dchoc/toolkit/Product;->getPrice()I

    move-result v4

    invoke-direct {v0, v2, v1, v3, v4}, Lcom/dchoc/idead/tracking/BuyCurrencyEvent;-><init>(Ljava/lang/String;III)V

    iput-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mInAppEvent:Lcom/dchoc/idead/tracking/BuyCurrencyEvent;

    goto :goto_1

    :cond_3
    new-instance v0, Lcom/dchoc/idead/tracking/BuyCurrencyEvent;

    iget-object v1, p0, Lcom/dchoc/hud/HUDSlot;->mInAppProduct:Lcom/dchoc/toolkit/Product;

    invoke-virtual {v1}, Lcom/dchoc/toolkit/Product;->getThirdPartyId()Ljava/lang/String;

    move-result-object v1

    iget-object v3, p0, Lcom/dchoc/hud/HUDSlot;->mInAppProduct:Lcom/dchoc/toolkit/Product;

    invoke-virtual {v3}, Lcom/dchoc/toolkit/Product;->getDchocId()I

    move-result v3

    invoke-static {v3}, Lcom/dchoc/windows/WindowMarket;->getProductAmount(I)I

    move-result v3

    iget-object v4, p0, Lcom/dchoc/hud/HUDSlot;->mInAppProduct:Lcom/dchoc/toolkit/Product;

    invoke-virtual {v4}, Lcom/dchoc/toolkit/Product;->getPrice()I

    move-result v4

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/dchoc/idead/tracking/BuyCurrencyEvent;-><init>(Ljava/lang/String;III)V

    iput-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mInAppEvent:Lcom/dchoc/idead/tracking/BuyCurrencyEvent;

    goto :goto_1

    :pswitch_1
    check-cast p1, Lcom/dchoc/idead/items/Item;

    iput-object p1, p0, Lcom/dchoc/hud/HUDSlot;->mItem:Lcom/dchoc/idead/items/Item;

    goto :goto_1

    :pswitch_2
    check-cast p1, Lcom/dchoc/idead/player/InventoryItem;

    iput-object p1, p0, Lcom/dchoc/hud/HUDSlot;->mInventoryItem:Lcom/dchoc/idead/player/InventoryItem;

    goto :goto_1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
        :pswitch_2
    .end packed-switch
.end method

.method public logicUpdate(I)V
    .locals 2

    invoke-virtual {p0}, Lcom/dchoc/hud/HUDSlot;->isVisible()Z

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    return-void

    :cond_1
    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Lcom/dchoc/hud/HUDSlot;->mObjects:[Lcom/dchoc/hud/HUDObject;

    array-length v1, v1

    if-ge v0, v1, :cond_0

    iget-object v1, p0, Lcom/dchoc/hud/HUDSlot;->mObjects:[Lcom/dchoc/hud/HUDObject;

    aget-object v1, v1, v0

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/dchoc/hud/HUDSlot;->mObjects:[Lcom/dchoc/hud/HUDObject;

    aget-object v1, v1, v0

    invoke-virtual {v1, p1}, Lcom/dchoc/hud/HUDObject;->logicUpdate(I)V

    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method public pointerEvent(Lcom/dchoc/idead/touch/TouchEvent;)V
    .locals 1

    invoke-virtual {p0}, Lcom/dchoc/hud/HUDSlot;->isVisible()Z

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    iget-boolean v0, p0, Lcom/dchoc/hud/HUDSlot;->mDisableButton:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mButton:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v0, p1}, Lcom/dchoc/hud/HUDButton;->pointerEvent(Lcom/dchoc/idead/touch/TouchEvent;)V

    goto :goto_0
.end method

.method public refresh()V
    .locals 7

    const/4 v6, 0x1

    const/4 v5, 0x2

    const/4 v4, 0x0

    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mInAppProduct:Lcom/dchoc/toolkit/Product;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mInAppProduct:Lcom/dchoc/toolkit/Product;

    invoke-virtual {v0}, Lcom/dchoc/toolkit/Product;->getDchocId()I

    move-result v0

    const/16 v1, 0x8

    if-ne v0, v1, :cond_0

    const/16 v0, 0x16

    invoke-static {v0}, Lcom/dchoc/hud/WindowManager;->getWindow(I)Lcom/dchoc/windows/Window;

    move-result-object v0

    check-cast v0, Lcom/dchoc/windows/WindowMarket;

    iget-boolean v0, v0, Lcom/dchoc/windows/WindowMarket;->flurryAdsAvailable:Z

    iput-boolean v0, p0, Lcom/dchoc/hud/HUDSlot;->adsAvailable:Z

    iget-boolean v0, p0, Lcom/dchoc/hud/HUDSlot;->adsAvailable:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mSaleIcon:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0, v6}, Lcom/dchoc/hud/HUDImage;->setVisible(Z)V

    :cond_0
    :goto_0
    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mButton:Lcom/dchoc/hud/HUDButton;

    invoke-direct {p0}, Lcom/dchoc/hud/HUDSlot;->getButtonVisibility()Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDButton;->setVisible(Z)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mButton:Lcom/dchoc/hud/HUDButton;

    invoke-direct {p0}, Lcom/dchoc/hud/HUDSlot;->getIconForButton()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDButton;->setIcon(I)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mButton:Lcom/dchoc/hud/HUDButton;

    invoke-direct {p0}, Lcom/dchoc/hud/HUDSlot;->getTextForButton()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDButton;->setText(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mButton:Lcom/dchoc/hud/HUDButton;

    invoke-direct {p0}, Lcom/dchoc/hud/HUDSlot;->getIsButtonEnabled()Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDButton;->setEnabled(Z)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mSlotCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v1, 0xf

    invoke-virtual {v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    iget-object v1, p0, Lcom/dchoc/hud/HUDSlot;->mEquippedLabel:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-direct {p0, v1, v4}, Lcom/dchoc/hud/HUDSlot;->applyEquippedText(Lcom/dchoc/hud/HUDAutoTextField;I)V

    iget-object v1, p0, Lcom/dchoc/hud/HUDSlot;->mEquippedLabel:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v1}, Lcom/dchoc/hud/HUDAutoTextField;->resizeToFit()V

    iget-object v1, p0, Lcom/dchoc/hud/HUDSlot;->mEquippedLabel:Lcom/dchoc/hud/HUDAutoTextField;

    iget v2, p0, Lcom/dchoc/hud/HUDSlot;->mWidth:I

    iget-object v3, p0, Lcom/dchoc/hud/HUDSlot;->mEquippedLabel:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v3}, Lcom/dchoc/hud/HUDAutoTextField;->getWidth()I

    move-result v3

    sub-int/2addr v2, v3

    div-int/lit8 v2, v2, 0x2

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v3

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v0

    add-int/2addr v0, v3

    iget-object v3, p0, Lcom/dchoc/hud/HUDSlot;->mEquippedLabel:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v3}, Lcom/dchoc/hud/HUDAutoTextField;->getHeight()I

    move-result v3

    mul-int/lit8 v3, v3, 0x3

    div-int/lit8 v3, v3, 0x2

    sub-int/2addr v0, v3

    invoke-virtual {v1, v2, v0}, Lcom/dchoc/hud/HUDAutoTextField;->setPosition(II)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mAmountLabel:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-direct {p0, v0, v5}, Lcom/dchoc/hud/HUDSlot;->applyAmountText(Lcom/dchoc/hud/HUDAutoTextField;I)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mUnlockLabel:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v6}, Lcom/dchoc/hud/HUDAutoTextField;->setVisible(Z)V

    invoke-direct {p0}, Lcom/dchoc/hud/HUDSlot;->getVisibleForCompleteQuestToUnlock()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mUnlockLabel:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-direct {p0, v0, v5}, Lcom/dchoc/hud/HUDSlot;->applyUnlockByMissionText(Lcom/dchoc/hud/HUDAutoTextField;I)V

    :goto_1
    invoke-direct {p0}, Lcom/dchoc/hud/HUDSlot;->getSoundId()I

    move-result v0

    iput v0, p0, Lcom/dchoc/hud/HUDSlot;->mSoundId:I

    return-void

    :cond_1
    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mSaleIcon:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0, v4}, Lcom/dchoc/hud/HUDImage;->setVisible(Z)V

    goto :goto_0

    :cond_2
    invoke-direct {p0}, Lcom/dchoc/hud/HUDSlot;->getVisibleForLevelUpToUnlock()Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mUnlockLabel:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-direct {p0, v0, v5}, Lcom/dchoc/hud/HUDSlot;->applyUnlockByLevelText(Lcom/dchoc/hud/HUDAutoTextField;I)V

    goto :goto_1

    :cond_3
    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mUnlockLabel:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v4}, Lcom/dchoc/hud/HUDAutoTextField;->setVisible(Z)V

    goto :goto_1
.end method

.method public setExternalButton(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/dchoc/hud/HUDSlot;->mExternalButton:Z

    return-void
.end method

.method public setRemoveMissionAndLevelLocks()V
    .locals 2

    iget-object v0, p0, Lcom/dchoc/hud/HUDSlot;->mUnlockLabel:Lcom/dchoc/hud/HUDAutoTextField;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDAutoTextField;->setVisible(Z)V

    return-void
.end method
