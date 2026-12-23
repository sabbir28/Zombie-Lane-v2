.class public Lcom/dchoc/idead/player/AvatarDescription;
.super Ljava/lang/Object;


# static fields
.field public static final CHARACTER_DOG:I = 0x2b

.field public static final CHARACTER_MAIN:I = 0xf

.field public static final CHARACTER_SPOUSE:I = 0x29


# instance fields
.field private mCharacter:I

.field private mCurrentItems:Ljava/util/Vector;

.field private mFemaleItems:Ljava/util/Vector;

.field private mGender:I

.field private mMaleItems:Ljava/util/Vector;

.field private mWeapon:Lcom/dchoc/idead/items/WeaponItem;


# direct methods
.method public constructor <init>(II)V
    .locals 2

    const/16 v1, 0xd

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p2, p0, Lcom/dchoc/idead/player/AvatarDescription;->mCharacter:I

    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0, v1}, Ljava/util/Vector;-><init>(I)V

    iput-object v0, p0, Lcom/dchoc/idead/player/AvatarDescription;->mMaleItems:Ljava/util/Vector;

    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0, v1}, Ljava/util/Vector;-><init>(I)V

    iput-object v0, p0, Lcom/dchoc/idead/player/AvatarDescription;->mFemaleItems:Ljava/util/Vector;

    invoke-virtual {p0, p1}, Lcom/dchoc/idead/player/AvatarDescription;->setGender(I)V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/dchoc/idead/player/AvatarDescription;->mWeapon:Lcom/dchoc/idead/items/WeaponItem;

    const/16 v0, 0xf

    if-eq p2, v0, :cond_0

    const/16 v0, 0x31

    invoke-static {v0}, Lcom/dchoc/idead/items/ItemManager;->getWeapon(I)Lcom/dchoc/idead/items/WeaponItem;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/player/AvatarDescription;->equipWeapon(Lcom/dchoc/idead/items/WeaponItem;)V

    :cond_0
    return-void
.end method

.method public constructor <init>(Lcom/dchoc/toolkit/DChocByteArray;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/EOFException;
        }
    .end annotation

    const/16 v1, 0xd

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0, v1}, Ljava/util/Vector;-><init>(I)V

    iput-object v0, p0, Lcom/dchoc/idead/player/AvatarDescription;->mMaleItems:Ljava/util/Vector;

    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0, v1}, Ljava/util/Vector;-><init>(I)V

    iput-object v0, p0, Lcom/dchoc/idead/player/AvatarDescription;->mFemaleItems:Ljava/util/Vector;

    invoke-virtual {p0, p1}, Lcom/dchoc/idead/player/AvatarDescription;->loadData(Lcom/dchoc/toolkit/DChocByteArray;)V

    return-void
.end method

.method private equipItem(Lcom/dchoc/idead/items/AvatarItem;Ljava/util/Vector;)V
    .locals 1

    if-nez p1, :cond_0

    :goto_0
    return-void

    :cond_0
    invoke-virtual {p1}, Lcom/dchoc/idead/items/AvatarItem;->getSubType()I

    move-result v0

    invoke-direct {p0, v0, p2}, Lcom/dchoc/idead/player/AvatarDescription;->unequipItem(ILjava/util/Vector;)V

    invoke-virtual {p2, p1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    goto :goto_0
.end method

.method private unequipItem(ILjava/util/Vector;)V
    .locals 2

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    invoke-virtual {p2}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_0

    invoke-virtual {p2, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/items/AvatarItem;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/AvatarItem;->getSubType()I

    move-result v0

    if-ne v0, p1, :cond_1

    invoke-static {v1, p2}, Lcom/dchoc/toolkit/ToolkitHelpers;->fastRemove(ILjava/util/Vector;)V

    :cond_0
    return-void

    :cond_1
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0
.end method


# virtual methods
.method public equipItem(Lcom/dchoc/idead/items/AvatarItem;)V
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/player/AvatarDescription;->mCurrentItems:Ljava/util/Vector;

    invoke-direct {p0, p1, v0}, Lcom/dchoc/idead/player/AvatarDescription;->equipItem(Lcom/dchoc/idead/items/AvatarItem;Ljava/util/Vector;)V

    return-void
.end method

.method public equipItemForGender(Lcom/dchoc/idead/items/AvatarItem;I)V
    .locals 1

    const/16 v0, 0x782

    if-ne p2, v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/player/AvatarDescription;->mFemaleItems:Ljava/util/Vector;

    invoke-direct {p0, p1, v0}, Lcom/dchoc/idead/player/AvatarDescription;->equipItem(Lcom/dchoc/idead/items/AvatarItem;Ljava/util/Vector;)V

    :goto_0
    return-void

    :cond_0
    iget-object v0, p0, Lcom/dchoc/idead/player/AvatarDescription;->mMaleItems:Ljava/util/Vector;

    invoke-direct {p0, p1, v0}, Lcom/dchoc/idead/player/AvatarDescription;->equipItem(Lcom/dchoc/idead/items/AvatarItem;Ljava/util/Vector;)V

    goto :goto_0
.end method

.method public equipWeapon(Lcom/dchoc/idead/items/WeaponItem;)V
    .locals 2

    if-eqz p1, :cond_0

    iget v0, p0, Lcom/dchoc/idead/player/AvatarDescription;->mGender:I

    const/16 v1, 0x2b

    if-ne v0, v1, :cond_1

    invoke-virtual {p1}, Lcom/dchoc/idead/items/WeaponItem;->getID()I

    move-result v0

    const/16 v1, 0x31

    if-eq v0, v1, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    iput-object p1, p0, Lcom/dchoc/idead/player/AvatarDescription;->mWeapon:Lcom/dchoc/idead/items/WeaponItem;

    goto :goto_0
.end method

.method public getCharacter()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/player/AvatarDescription;->mCharacter:I

    return v0
.end method

.method public getGender()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/player/AvatarDescription;->mGender:I

    return v0
.end method

.method public getItem(I)Lcom/dchoc/idead/items/AvatarItem;
    .locals 3

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    iget-object v0, p0, Lcom/dchoc/idead/player/AvatarDescription;->mCurrentItems:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_1

    iget-object v0, p0, Lcom/dchoc/idead/player/AvatarDescription;->mCurrentItems:Ljava/util/Vector;

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/items/AvatarItem;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/AvatarItem;->getSubType()I

    move-result v2

    if-ne v2, p1, :cond_0

    :goto_1
    return-object v0

    :cond_0
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    goto :goto_1
.end method

.method public getItems()Ljava/util/Vector;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/player/AvatarDescription;->mCurrentItems:Ljava/util/Vector;

    return-object v0
.end method

.method public getWeapon()Lcom/dchoc/idead/items/WeaponItem;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/player/AvatarDescription;->mWeapon:Lcom/dchoc/idead/items/WeaponItem;

    return-object v0
.end method

.method public isEquipped(Lcom/dchoc/idead/items/AvatarItem;)Z
    .locals 4

    const/4 v2, 0x0

    if-nez p1, :cond_1

    :cond_0
    :goto_0
    return v2

    :cond_1
    move v1, v2

    :goto_1
    iget-object v0, p0, Lcom/dchoc/idead/player/AvatarDescription;->mCurrentItems:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/player/AvatarDescription;->mCurrentItems:Ljava/util/Vector;

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/items/AvatarItem;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/AvatarItem;->getID()I

    move-result v0

    invoke-virtual {p1}, Lcom/dchoc/idead/items/AvatarItem;->getID()I

    move-result v3

    if-ne v0, v3, :cond_2

    const/4 v2, 0x1

    goto :goto_0

    :cond_2
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_1
.end method

.method public isEquippedWithGroup(I)Z
    .locals 3

    const/4 v2, 0x0

    const/4 v0, -0x1

    if-ne p1, v0, :cond_1

    :cond_0
    :goto_0
    return v2

    :cond_1
    move v1, v2

    :goto_1
    iget-object v0, p0, Lcom/dchoc/idead/player/AvatarDescription;->mCurrentItems:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/player/AvatarDescription;->mCurrentItems:Ljava/util/Vector;

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/items/AvatarItem;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/AvatarItem;->getGroup()I

    move-result v0

    if-ne v0, p1, :cond_2

    const/4 v2, 0x1

    goto :goto_0

    :cond_2
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_1
.end method

.method public loadData(Lcom/dchoc/toolkit/DChocByteArray;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/EOFException;
        }
    .end annotation

    const/4 v1, 0x0

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readShort()S

    move-result v0

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/player/AvatarDescription;->setGender(I)V

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readShort()S

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/player/AvatarDescription;->mCharacter:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readShort()S

    move-result v0

    invoke-static {v0}, Lcom/dchoc/idead/items/ItemManager;->getWeapon(I)Lcom/dchoc/idead/items/WeaponItem;

    move-result-object v0

    if-nez v0, :cond_0

    const/16 v0, 0x31

    invoke-static {v0}, Lcom/dchoc/idead/items/ItemManager;->getWeapon(I)Lcom/dchoc/idead/items/WeaponItem;

    move-result-object v0

    :cond_0
    invoke-virtual {p0, v0}, Lcom/dchoc/idead/player/AvatarDescription;->equipWeapon(Lcom/dchoc/idead/items/WeaponItem;)V

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readShort()S

    move-result v2

    move v0, v1

    :goto_0
    if-ge v0, v2, :cond_1

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readShort()S

    move-result v3

    invoke-static {v3}, Lcom/dchoc/idead/items/ItemManager;->getAvatar(I)Lcom/dchoc/idead/items/AvatarItem;

    move-result-object v3

    iget-object v4, p0, Lcom/dchoc/idead/player/AvatarDescription;->mMaleItems:Ljava/util/Vector;

    invoke-direct {p0, v3, v4}, Lcom/dchoc/idead/player/AvatarDescription;->equipItem(Lcom/dchoc/idead/items/AvatarItem;Ljava/util/Vector;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readShort()S

    move-result v2

    move v0, v1

    :goto_1
    if-ge v0, v2, :cond_2

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readShort()S

    move-result v1

    invoke-static {v1}, Lcom/dchoc/idead/items/ItemManager;->getAvatar(I)Lcom/dchoc/idead/items/AvatarItem;

    move-result-object v1

    iget-object v3, p0, Lcom/dchoc/idead/player/AvatarDescription;->mFemaleItems:Ljava/util/Vector;

    invoke-direct {p0, v1, v3}, Lcom/dchoc/idead/player/AvatarDescription;->equipItem(Lcom/dchoc/idead/items/AvatarItem;Ljava/util/Vector;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_2
    iget v0, p0, Lcom/dchoc/idead/player/AvatarDescription;->mGender:I

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/player/AvatarDescription;->setGender(I)V

    return-void
.end method

.method public saveData(Lcom/dchoc/toolkit/DChocByteArray;)V
    .locals 3

    const/4 v2, 0x0

    iget v0, p0, Lcom/dchoc/idead/player/AvatarDescription;->mGender:I

    invoke-virtual {p1, v0}, Lcom/dchoc/toolkit/DChocByteArray;->writeShort(I)V

    iget v0, p0, Lcom/dchoc/idead/player/AvatarDescription;->mCharacter:I

    invoke-virtual {p1, v0}, Lcom/dchoc/toolkit/DChocByteArray;->writeShort(I)V

    iget-object v0, p0, Lcom/dchoc/idead/player/AvatarDescription;->mWeapon:Lcom/dchoc/idead/items/WeaponItem;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/player/AvatarDescription;->mWeapon:Lcom/dchoc/idead/items/WeaponItem;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/WeaponItem;->getID()I

    move-result v0

    :goto_0
    invoke-virtual {p1, v0}, Lcom/dchoc/toolkit/DChocByteArray;->writeShort(I)V

    iget-object v0, p0, Lcom/dchoc/idead/player/AvatarDescription;->mMaleItems:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/dchoc/toolkit/DChocByteArray;->writeShort(I)V

    move v1, v2

    :goto_1
    iget-object v0, p0, Lcom/dchoc/idead/player/AvatarDescription;->mMaleItems:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_1

    iget-object v0, p0, Lcom/dchoc/idead/player/AvatarDescription;->mMaleItems:Ljava/util/Vector;

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/items/AvatarItem;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/AvatarItem;->getID()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/dchoc/toolkit/DChocByteArray;->writeShort(I)V

    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_1

    :cond_0
    const/4 v0, -0x1

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/dchoc/idead/player/AvatarDescription;->mFemaleItems:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/dchoc/toolkit/DChocByteArray;->writeShort(I)V

    :goto_2
    iget-object v0, p0, Lcom/dchoc/idead/player/AvatarDescription;->mFemaleItems:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v2, v0, :cond_2

    iget-object v0, p0, Lcom/dchoc/idead/player/AvatarDescription;->mFemaleItems:Ljava/util/Vector;

    invoke-virtual {v0, v2}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/items/AvatarItem;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/AvatarItem;->getID()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/dchoc/toolkit/DChocByteArray;->writeShort(I)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    :cond_2
    return-void
.end method

.method public setGender(I)V
    .locals 2

    iput p1, p0, Lcom/dchoc/idead/player/AvatarDescription;->mGender:I

    iget v0, p0, Lcom/dchoc/idead/player/AvatarDescription;->mGender:I

    const/16 v1, 0x782

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/player/AvatarDescription;->mFemaleItems:Ljava/util/Vector;

    iput-object v0, p0, Lcom/dchoc/idead/player/AvatarDescription;->mCurrentItems:Ljava/util/Vector;

    :goto_0
    return-void

    :cond_0
    iget-object v0, p0, Lcom/dchoc/idead/player/AvatarDescription;->mMaleItems:Ljava/util/Vector;

    iput-object v0, p0, Lcom/dchoc/idead/player/AvatarDescription;->mCurrentItems:Ljava/util/Vector;

    goto :goto_0
.end method

.method public unequipItem(I)V
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/player/AvatarDescription;->mCurrentItems:Ljava/util/Vector;

    invoke-direct {p0, p1, v0}, Lcom/dchoc/idead/player/AvatarDescription;->unequipItem(ILjava/util/Vector;)V

    return-void
.end method
