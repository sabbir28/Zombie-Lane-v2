.class public final Lcom/dchoc/windows/WindowLevelUpUpgrade;
.super Lcom/dchoc/windows/WindowLevelUpBase;


# static fields
.field private static final COLLISION_ID_UNLOCKED_ITEM:I = 0x33

.field private static final COLLISION_ID_UNLOCKED_TEXT:I = 0x32

.field private static final SHOW_CUSTOMIZE_UNLOCKS:Z

.field private static final SHOW_GIFT_UNLOCKS:Z

.field private static mItemSlot:Lcom/dchoc/hud/HUDSlot;

.field private static smUnlockedItems:[Lcom/dchoc/idead/items/Item;


# instance fields
.field private mUnlockedText:Lcom/dchoc/hud/HUDAutoTextField;


# direct methods
.method public constructor <init>()V
    .locals 1

    const v0, 0x109b4

    invoke-direct {p0, v0}, Lcom/dchoc/windows/WindowLevelUpBase;-><init>(I)V

    invoke-static {}, Lcom/dchoc/windows/WindowLevelUpUpgrade;->initUnlockArrays()V

    return-void
.end method

.method private static initUnlockArrays()V
    .locals 7

    const/4 v2, 0x0

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v3

    const/16 v0, 0x96

    new-array v0, v0, [Lcom/dchoc/idead/items/Item;

    sput-object v0, Lcom/dchoc/windows/WindowLevelUpUpgrade;->smUnlockedItems:[Lcom/dchoc/idead/items/Item;

    const/16 v0, 0x773

    invoke-static {v0}, Lcom/dchoc/idead/items/ItemManager;->getItems(I)Ljava/util/Vector;

    move-result-object v4

    move v1, v2

    :goto_0
    invoke-virtual {v4}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_1

    invoke-virtual {v4, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/items/WeaponItem;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/dchoc/idead/items/WeaponItem;->getRequiredLevel()I

    move-result v5

    const/4 v6, 0x1

    if-le v5, v6, :cond_0

    if-le v5, v3, :cond_0

    sget-object v6, Lcom/dchoc/windows/WindowLevelUpUpgrade;->smUnlockedItems:[Lcom/dchoc/idead/items/Item;

    array-length v6, v6

    if-ge v5, v6, :cond_0

    sget-object v6, Lcom/dchoc/windows/WindowLevelUpUpgrade;->smUnlockedItems:[Lcom/dchoc/idead/items/Item;

    aput-object v0, v6, v5

    :cond_0
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0

    :cond_1
    :goto_1
    sget-object v0, Lcom/dchoc/windows/WindowLevelUpUpgrade;->smUnlockedItems:[Lcom/dchoc/idead/items/Item;

    array-length v0, v0

    if-ge v2, v0, :cond_3

    sget-object v0, Lcom/dchoc/windows/WindowLevelUpUpgrade;->smUnlockedItems:[Lcom/dchoc/idead/items/Item;

    aget-object v0, v0, v2

    if-eqz v0, :cond_2

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_3
    return-void
.end method

.method public static isUpgrade(I)Z
    .locals 1

    sget-object v0, Lcom/dchoc/windows/WindowLevelUpUpgrade;->smUnlockedItems:[Lcom/dchoc/idead/items/Item;

    array-length v0, v0

    if-ge p0, v0, :cond_0

    sget-object v0, Lcom/dchoc/windows/WindowLevelUpUpgrade;->smUnlockedItems:[Lcom/dchoc/idead/items/Item;

    aget-object v0, v0, p0

    if-nez v0, :cond_1

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_1
    const/4 v0, 0x1

    goto :goto_0
.end method


# virtual methods
.method protected createObjects()V
    .locals 2

    iget-object v0, p0, Lcom/dchoc/windows/WindowLevelUpUpgrade;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v1, p0, Lcom/dchoc/windows/WindowLevelUpUpgrade;->mRectangleBG:Lcom/dchoc/hud/RoundRectangle;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowLevelUpUpgrade;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v1, p0, Lcom/dchoc/windows/WindowLevelUpUpgrade;->mRectangleRewards:Lcom/dchoc/hud/SlotBackground;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowLevelUpUpgrade;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v1, p0, Lcom/dchoc/windows/WindowLevelUpUpgrade;->smTitleText:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowLevelUpUpgrade;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v1, p0, Lcom/dchoc/windows/WindowLevelUpUpgrade;->smRewardsText:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowLevelUpUpgrade;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v1, p0, Lcom/dchoc/windows/WindowLevelUpUpgrade;->mUnlockedText:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowLevelUpUpgrade;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowLevelUpUpgrade;->mItemSlot:Lcom/dchoc/hud/HUDSlot;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowLevelUpUpgrade;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v1, p0, Lcom/dchoc/windows/WindowLevelUpUpgrade;->smButtonOk:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowLevelUpUpgrade;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v1, p0, Lcom/dchoc/windows/WindowLevelUpUpgrade;->mRewardIconsPanel:Lcom/dchoc/hud/HUDRewardsPanel;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowLevelUpUpgrade;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v1, p0, Lcom/dchoc/windows/WindowLevelUpUpgrade;->smForegroundStars:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowLevelUpUpgrade;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v1, p0, Lcom/dchoc/windows/WindowLevelUpUpgrade;->smLevel:Lcom/dchoc/hud/HUDInteger;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    return-void
.end method

.method public init(I)V
    .locals 5

    invoke-super {p0, p1}, Lcom/dchoc/windows/WindowLevelUpBase;->init(I)V

    sget-object v0, Lcom/dchoc/windows/WindowLevelUpUpgrade;->smUnlockedItems:[Lcom/dchoc/idead/items/Item;

    aget-object v0, v0, p1

    if-eqz v0, :cond_0

    sget-object v1, Lcom/dchoc/windows/WindowLevelUpUpgrade;->mItemSlot:Lcom/dchoc/hud/HUDSlot;

    invoke-virtual {v1, v0, p0}, Lcom/dchoc/hud/HUDSlot;->init(Ljava/lang/Object;Lcom/dchoc/hud/HUDObject;)V

    const/16 v0, 0x33

    invoke-virtual {p0, v0}, Lcom/dchoc/windows/WindowLevelUpUpgrade;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    sget-object v1, Lcom/dchoc/windows/WindowLevelUpUpgrade;->mItemSlot:Lcom/dchoc/hud/HUDSlot;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v2

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v3

    sget-object v4, Lcom/dchoc/windows/WindowLevelUpUpgrade;->mItemSlot:Lcom/dchoc/hud/HUDSlot;

    invoke-virtual {v4}, Lcom/dchoc/hud/HUDSlot;->getWidth()I

    move-result v4

    sub-int/2addr v3, v4

    div-int/lit8 v3, v3, 0x2

    add-int/2addr v2, v3

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v3

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v0

    sget-object v4, Lcom/dchoc/windows/WindowLevelUpUpgrade;->mItemSlot:Lcom/dchoc/hud/HUDSlot;

    invoke-virtual {v4}, Lcom/dchoc/hud/HUDSlot;->getHeight()I

    move-result v4

    sub-int/2addr v0, v4

    div-int/lit8 v0, v0, 0x2

    add-int/2addr v0, v3

    invoke-virtual {v1, v2, v0}, Lcom/dchoc/hud/HUDSlot;->setPosition(II)V

    :cond_0
    return-void
.end method

.method protected initComponents()V
    .locals 3

    const/4 v2, 0x1

    invoke-super {p0}, Lcom/dchoc/windows/WindowLevelUpBase;->initComponents()V

    new-instance v0, Lcom/dchoc/hud/HUDAutoTextField;

    const/16 v1, 0x32

    invoke-virtual {p0, v1}, Lcom/dchoc/windows/WindowLevelUpUpgrade;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/dchoc/hud/HUDAutoTextField;-><init>(Lcom/dchoc/spriteobject/CollisionBox;)V

    iput-object v0, p0, Lcom/dchoc/windows/WindowLevelUpUpgrade;->mUnlockedText:Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v0, p0, Lcom/dchoc/windows/WindowLevelUpUpgrade;->mUnlockedText:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v2, v2}, Lcom/dchoc/hud/HUDAutoTextField;->setCentered(ZZ)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowLevelUpUpgrade;->mUnlockedText:Lcom/dchoc/hud/HUDAutoTextField;

    const/16 v1, 0x72

    const/4 v2, 0x4

    invoke-static {v2}, Lcom/dchoc/DCiDead;->getFont(I)Lcom/dchoc/imagefont/ImageFont;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/hud/HUDAutoTextField;->setText(ILcom/dchoc/imagefont/ImageFont;)V

    new-instance v0, Lcom/dchoc/hud/HUDSlot;

    invoke-direct {v0}, Lcom/dchoc/hud/HUDSlot;-><init>()V

    sput-object v0, Lcom/dchoc/windows/WindowLevelUpUpgrade;->mItemSlot:Lcom/dchoc/hud/HUDSlot;

    return-void
.end method
