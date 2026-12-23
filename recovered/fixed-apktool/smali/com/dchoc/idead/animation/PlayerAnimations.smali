.class public Lcom/dchoc/idead/animation/PlayerAnimations;
.super Lcom/dchoc/idead/animation/CharacterAnimations;


# instance fields
.field private mCurrentWeaponFrame:I

.field private mGender:I

.field private mItems:Ljava/util/Vector;

.field private mWeapon:Lcom/dchoc/idead/items/WeaponItem;


# direct methods
.method public constructor <init>(I)V
    .locals 2

    invoke-direct {p0, p1}, Lcom/dchoc/idead/animation/CharacterAnimations;-><init>(I)V

    new-instance v0, Ljava/util/Vector;

    const/16 v1, 0xd

    invoke-direct {v0, v1}, Ljava/util/Vector;-><init>(I)V

    iput-object v0, p0, Lcom/dchoc/idead/animation/PlayerAnimations;->mItems:Ljava/util/Vector;

    return-void
.end method

.method private drawWeapon(FFLcom/dchoc/idead/items/WeaponItem;I)V
    .locals 7

    const/4 v2, 0x0

    const/4 v3, 0x1

    iget-object v0, p0, Lcom/dchoc/idead/animation/PlayerAnimations;->mObject:Lcom/dchoc/idead/isometric/IsometricObject;

    check-cast v0, Lcom/dchoc/idead/characters/PlayerCharacter;

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/dchoc/idead/animation/PlayerAnimations;->drawItem(FFLcom/dchoc/idead/items/Item;I)V

    invoke-virtual {p3}, Lcom/dchoc/idead/items/WeaponItem;->getAnimations()[Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v4

    invoke-virtual {v0}, Lcom/dchoc/idead/characters/PlayerCharacter;->isAttacking()Z

    move-result v1

    if-eqz v1, :cond_1

    iget v1, p0, Lcom/dchoc/idead/animation/PlayerAnimations;->mAnimation:I

    invoke-static {v1, v4}, Lcom/dchoc/idead/animation/PlayerAnimations;->isValidAnimation(I[Lcom/dchoc/spriteobject/SpriteObject;)Z

    move-result v1

    if-eqz v1, :cond_1

    iget v1, p0, Lcom/dchoc/idead/animation/PlayerAnimations;->mAnimation:I

    invoke-virtual {v0}, Lcom/dchoc/idead/characters/PlayerCharacter;->getAvatar()Lcom/dchoc/idead/player/AvatarDescription;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/player/AvatarDescription;->getGender()I

    move-result v0

    const/16 v5, 0x782

    if-ne v0, v5, :cond_5

    array-length v0, v4

    shr-int/lit8 v0, v0, 0x1

    add-int/2addr v0, v1

    :goto_0
    iget v1, p0, Lcom/dchoc/idead/animation/PlayerAnimations;->mCurrentWeaponFrame:I

    aget-object v5, v4, v0

    invoke-virtual {v5}, Lcom/dchoc/spriteobject/SpriteObject;->getCurrentFrameIndex()I

    move-result v5

    if-eq v1, v5, :cond_2

    aget-object v1, v4, v0

    const/16 v5, 0xb

    invoke-virtual {v1, v5}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    if-eqz v1, :cond_4

    invoke-virtual {p3}, Lcom/dchoc/idead/items/WeaponItem;->playWeaponSound()V

    move v1, v2

    :goto_1
    aget-object v5, v4, v0

    const/16 v6, 0xa

    invoke-virtual {v5, v6}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v5

    if-eqz v5, :cond_3

    iget-object v1, p0, Lcom/dchoc/idead/animation/PlayerAnimations;->mAnimationMarks:[Z

    aput-boolean v3, v1, v3

    :goto_2
    if-eqz v2, :cond_0

    invoke-virtual {p0}, Lcom/dchoc/idead/animation/PlayerAnimations;->clearMarks()V

    :cond_0
    :goto_3
    aget-object v0, v4, v0

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/SpriteObject;->getCurrentFrameIndex()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/animation/PlayerAnimations;->mCurrentWeaponFrame:I

    :cond_1
    return-void

    :cond_2
    invoke-virtual {p0}, Lcom/dchoc/idead/animation/PlayerAnimations;->clearMarks()V

    goto :goto_3

    :cond_3
    move v2, v1

    goto :goto_2

    :cond_4
    move v1, v3

    goto :goto_1

    :cond_5
    move v0, v1

    goto :goto_0
.end method

.method private loadItems()V
    .locals 6

    iget-object v0, p0, Lcom/dchoc/idead/animation/PlayerAnimations;->mObject:Lcom/dchoc/idead/isometric/IsometricObject;

    check-cast v0, Lcom/dchoc/idead/characters/PlayerCharacter;

    invoke-virtual {v0}, Lcom/dchoc/idead/characters/PlayerCharacter;->getAvatar()Lcom/dchoc/idead/player/AvatarDescription;

    move-result-object v3

    invoke-virtual {v3}, Lcom/dchoc/idead/player/AvatarDescription;->getItems()Ljava/util/Vector;

    move-result-object v4

    iget-object v1, p0, Lcom/dchoc/idead/animation/PlayerAnimations;->mItems:Ljava/util/Vector;

    invoke-virtual {v1}, Ljava/util/Vector;->removeAllElements()V

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    invoke-virtual {v4}, Ljava/util/Vector;->size()I

    move-result v1

    if-ge v2, v1, :cond_0

    invoke-virtual {v4, v2}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/dchoc/idead/items/Item;

    invoke-virtual {v1}, Lcom/dchoc/idead/items/Item;->loadAnimations()[Lcom/dchoc/spriteobject/SpriteObject;

    iget-object v5, p0, Lcom/dchoc/idead/animation/PlayerAnimations;->mItems:Ljava/util/Vector;

    invoke-virtual {v5, v1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    add-int/lit8 v1, v2, 0x1

    move v2, v1

    goto :goto_0

    :cond_0
    invoke-virtual {v3}, Lcom/dchoc/idead/player/AvatarDescription;->getWeapon()Lcom/dchoc/idead/items/WeaponItem;

    move-result-object v1

    invoke-virtual {v0}, Lcom/dchoc/idead/characters/PlayerCharacter;->isAttacking()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-virtual {v0}, Lcom/dchoc/idead/characters/PlayerCharacter;->getAttackWeapon()Lcom/dchoc/idead/items/WeaponItem;

    move-result-object v0

    :goto_1
    iput-object v0, p0, Lcom/dchoc/idead/animation/PlayerAnimations;->mWeapon:Lcom/dchoc/idead/items/WeaponItem;

    iget-object v0, p0, Lcom/dchoc/idead/animation/PlayerAnimations;->mWeapon:Lcom/dchoc/idead/items/WeaponItem;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/dchoc/idead/animation/PlayerAnimations;->mWeapon:Lcom/dchoc/idead/items/WeaponItem;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/WeaponItem;->loadAnimations()[Lcom/dchoc/spriteobject/SpriteObject;

    :cond_1
    return-void

    :cond_2
    move-object v0, v1

    goto :goto_1
.end method

.method private unloadItems()V
    .locals 2

    iget-object v0, p0, Lcom/dchoc/idead/animation/PlayerAnimations;->mWeapon:Lcom/dchoc/idead/items/WeaponItem;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/animation/PlayerAnimations;->mWeapon:Lcom/dchoc/idead/items/WeaponItem;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/WeaponItem;->unloadAnimations()V

    :cond_0
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    iget-object v0, p0, Lcom/dchoc/idead/animation/PlayerAnimations;->mItems:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_1

    iget-object v0, p0, Lcom/dchoc/idead/animation/PlayerAnimations;->mItems:Ljava/util/Vector;

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/items/Item;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/Item;->unloadAnimations()V

    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0

    :cond_1
    return-void
.end method

.method private updateItems()V
    .locals 8

    const/4 v3, 0x0

    const/4 v7, -0x1

    iget-object v0, p0, Lcom/dchoc/idead/animation/PlayerAnimations;->mObject:Lcom/dchoc/idead/isometric/IsometricObject;

    check-cast v0, Lcom/dchoc/idead/characters/PlayerCharacter;

    invoke-virtual {v0}, Lcom/dchoc/idead/characters/PlayerCharacter;->getAvatar()Lcom/dchoc/idead/player/AvatarDescription;

    move-result-object v4

    invoke-virtual {v4}, Lcom/dchoc/idead/player/AvatarDescription;->getItems()Ljava/util/Vector;

    move-result-object v5

    move v2, v3

    :goto_0
    iget-object v1, p0, Lcom/dchoc/idead/animation/PlayerAnimations;->mItems:Ljava/util/Vector;

    invoke-virtual {v1}, Ljava/util/Vector;->size()I

    move-result v1

    if-ge v2, v1, :cond_1

    iget-object v1, p0, Lcom/dchoc/idead/animation/PlayerAnimations;->mItems:Ljava/util/Vector;

    invoke-virtual {v1, v2}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/dchoc/idead/items/Item;

    invoke-virtual {v5, v1}, Ljava/util/Vector;->indexOf(Ljava/lang/Object;)I

    move-result v6

    if-ne v6, v7, :cond_0

    invoke-virtual {v1}, Lcom/dchoc/idead/items/Item;->unloadAnimations()V

    iget-object v1, p0, Lcom/dchoc/idead/animation/PlayerAnimations;->mItems:Ljava/util/Vector;

    invoke-static {v2, v1}, Lcom/dchoc/toolkit/ToolkitHelpers;->fastRemove(ILjava/util/Vector;)V

    move v1, v2

    :goto_1
    move v2, v1

    goto :goto_0

    :cond_0
    add-int/lit8 v1, v2, 0x1

    goto :goto_1

    :cond_1
    :goto_2
    invoke-virtual {v5}, Ljava/util/Vector;->size()I

    move-result v1

    if-ge v3, v1, :cond_3

    invoke-virtual {v5, v3}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/dchoc/idead/items/Item;

    iget-object v2, p0, Lcom/dchoc/idead/animation/PlayerAnimations;->mItems:Ljava/util/Vector;

    invoke-virtual {v2, v1}, Ljava/util/Vector;->indexOf(Ljava/lang/Object;)I

    move-result v2

    if-ne v2, v7, :cond_2

    invoke-virtual {v1}, Lcom/dchoc/idead/items/Item;->loadAnimations()[Lcom/dchoc/spriteobject/SpriteObject;

    iget-object v2, p0, Lcom/dchoc/idead/animation/PlayerAnimations;->mItems:Ljava/util/Vector;

    invoke-virtual {v2, v1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    :cond_3
    invoke-virtual {v4}, Lcom/dchoc/idead/player/AvatarDescription;->getWeapon()Lcom/dchoc/idead/items/WeaponItem;

    move-result-object v1

    invoke-virtual {v0}, Lcom/dchoc/idead/characters/PlayerCharacter;->isAttacking()Z

    move-result v2

    if-eqz v2, :cond_7

    invoke-virtual {v0}, Lcom/dchoc/idead/characters/PlayerCharacter;->getAttackWeapon()Lcom/dchoc/idead/items/WeaponItem;

    move-result-object v0

    :goto_3
    iget-object v1, p0, Lcom/dchoc/idead/animation/PlayerAnimations;->mWeapon:Lcom/dchoc/idead/items/WeaponItem;

    if-eq v1, v0, :cond_6

    iget-object v1, p0, Lcom/dchoc/idead/animation/PlayerAnimations;->mWeapon:Lcom/dchoc/idead/items/WeaponItem;

    if-eqz v1, :cond_4

    iget-object v1, p0, Lcom/dchoc/idead/animation/PlayerAnimations;->mWeapon:Lcom/dchoc/idead/items/WeaponItem;

    invoke-virtual {v1}, Lcom/dchoc/idead/items/WeaponItem;->unloadAnimations()V

    :cond_4
    if-eqz v0, :cond_5

    invoke-virtual {v0}, Lcom/dchoc/idead/items/WeaponItem;->loadAnimations()[Lcom/dchoc/spriteobject/SpriteObject;

    :cond_5
    iput-object v0, p0, Lcom/dchoc/idead/animation/PlayerAnimations;->mWeapon:Lcom/dchoc/idead/items/WeaponItem;

    :cond_6
    return-void

    :cond_7
    move-object v0, v1

    goto :goto_3
.end method


# virtual methods
.method public changeAnimation(IZ)V
    .locals 1

    invoke-super {p0, p1, p2}, Lcom/dchoc/idead/animation/CharacterAnimations;->changeAnimation(IZ)V

    const/4 v0, 0x0

    iput v0, p0, Lcom/dchoc/idead/animation/PlayerAnimations;->mCurrentWeaponFrame:I

    return-void
.end method

.method public doDraw(FF)V
    .locals 13

    const/16 v12, 0x31

    const/4 v4, 0x0

    const v11, -0x7f7f80

    const v10, 0x3ecccccd    # 0.4f

    iget-object v0, p0, Lcom/dchoc/idead/animation/PlayerAnimations;->mObject:Lcom/dchoc/idead/isometric/IsometricObject;

    check-cast v0, Lcom/dchoc/idead/characters/PlayerCharacter;

    iget-object v1, p0, Lcom/dchoc/idead/animation/PlayerAnimations;->mObject:Lcom/dchoc/idead/isometric/IsometricObject;

    invoke-virtual {v1}, Lcom/dchoc/idead/isometric/IsometricObject;->getItem()Lcom/dchoc/idead/items/Item;

    move-result-object v1

    check-cast v1, Lcom/dchoc/idead/items/PlayerItem;

    invoke-virtual {v0}, Lcom/dchoc/idead/characters/PlayerCharacter;->getAvatar()Lcom/dchoc/idead/player/AvatarDescription;

    move-result-object v5

    invoke-virtual {v1}, Lcom/dchoc/idead/items/PlayerItem;->getGender()I

    move-result v2

    invoke-virtual {v5}, Lcom/dchoc/idead/player/AvatarDescription;->getGender()I

    move-result v3

    if-eq v2, v3, :cond_0

    invoke-virtual {v5}, Lcom/dchoc/idead/player/AvatarDescription;->getGender()I

    move-result v1

    invoke-static {v1}, Lcom/dchoc/idead/items/ItemManager;->getPlayer(I)Lcom/dchoc/idead/items/PlayerItem;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/dchoc/idead/animation/PlayerAnimations;->loadAnimations(Lcom/dchoc/idead/items/Item;)V

    iget-object v2, p0, Lcom/dchoc/idead/animation/PlayerAnimations;->mObject:Lcom/dchoc/idead/isometric/IsometricObject;

    invoke-virtual {v2, v1}, Lcom/dchoc/idead/isometric/IsometricObject;->setItem(Lcom/dchoc/idead/items/Item;)V

    :cond_0
    move-object v2, v1

    invoke-direct {p0}, Lcom/dchoc/idead/animation/PlayerAnimations;->updateItems()V

    invoke-virtual {p0}, Lcom/dchoc/idead/animation/PlayerAnimations;->getElapsedTime()I

    move-result v6

    const/16 v1, 0x84b

    invoke-virtual {v5, v1}, Lcom/dchoc/idead/player/AvatarDescription;->getItem(I)Lcom/dchoc/idead/items/AvatarItem;

    move-result-object v7

    iget v1, p0, Lcom/dchoc/idead/animation/PlayerAnimations;->mDirection:I

    const/4 v3, 0x3

    if-ne v1, v3, :cond_6

    const/4 v1, 0x1

    move v3, v1

    :goto_0
    sget-object v1, Lcom/dchoc/idead/items/AvatarItem;->DRAWING_ORDER:[I

    array-length v1, v1

    if-ge v4, v1, :cond_b

    const/16 v1, 0x84a

    sget-object v8, Lcom/dchoc/idead/items/AvatarItem;->DRAWING_ORDER:[I

    aget v8, v8, v4

    if-ne v1, v8, :cond_7

    if-eqz v7, :cond_1

    invoke-virtual {v7}, Lcom/dchoc/idead/items/AvatarItem;->getColorModification()I

    move-result v1

    if-eq v1, v11, :cond_1

    invoke-static {}, Lcom/dchoc/opengl/OGL;->pushParameters()Lcom/dchoc/opengl/OGLParameters;

    invoke-virtual {v7}, Lcom/dchoc/idead/items/AvatarItem;->getColorModification()I

    move-result v1

    invoke-static {v1}, Lcom/dchoc/opengl/OGL;->setColorModification(I)V

    iget-object v1, p0, Lcom/dchoc/idead/animation/PlayerAnimations;->mObject:Lcom/dchoc/idead/isometric/IsometricObject;

    instance-of v1, v1, Lcom/dchoc/idead/characters/NeighborCharacter;

    if-eqz v1, :cond_1

    invoke-static {}, Lcom/dchoc/idead/GameEngineUtils;->isAtNeigborsPlace()Z

    move-result v1

    if-nez v1, :cond_1

    iget-object v1, p0, Lcom/dchoc/idead/animation/PlayerAnimations;->mObject:Lcom/dchoc/idead/isometric/IsometricObject;

    check-cast v1, Lcom/dchoc/idead/characters/NeighborCharacter;

    invoke-virtual {v1}, Lcom/dchoc/idead/characters/NeighborCharacter;->getProfile()Lcom/dchoc/idead/player/NeighborProfile;

    move-result-object v1

    invoke-virtual {v1}, Lcom/dchoc/idead/player/NeighborProfile;->isWifiFriend()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-static {v10}, Lcom/dchoc/opengl/OGL;->setAlpha(F)V

    :cond_1
    iget v1, p0, Lcom/dchoc/idead/animation/PlayerAnimations;->mAnimation:I

    iget-object v8, p0, Lcom/dchoc/idead/animation/PlayerAnimations;->mAnimations:[Lcom/dchoc/spriteobject/SpriteObject;

    invoke-static {v1, v8}, Lcom/dchoc/idead/animation/PlayerAnimations;->isValidAnimation(I[Lcom/dchoc/spriteobject/SpriteObject;)Z

    move-result v1

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/dchoc/idead/animation/PlayerAnimations;->mAnimations:[Lcom/dchoc/spriteobject/SpriteObject;

    iget v8, p0, Lcom/dchoc/idead/animation/PlayerAnimations;->mAnimation:I

    aget-object v1, v1, v8

    invoke-virtual {v1, p1, p2, v3}, Lcom/dchoc/spriteobject/SpriteObject;->draw(FFI)V

    :cond_2
    if-eqz v7, :cond_4

    invoke-virtual {v7}, Lcom/dchoc/idead/items/AvatarItem;->getColorModification()I

    move-result v1

    if-eq v1, v11, :cond_4

    iget-object v1, p0, Lcom/dchoc/idead/animation/PlayerAnimations;->mObject:Lcom/dchoc/idead/isometric/IsometricObject;

    instance-of v1, v1, Lcom/dchoc/idead/characters/NeighborCharacter;

    if-eqz v1, :cond_3

    invoke-static {}, Lcom/dchoc/idead/GameEngineUtils;->isAtNeigborsPlace()Z

    move-result v1

    if-nez v1, :cond_3

    iget-object v1, p0, Lcom/dchoc/idead/animation/PlayerAnimations;->mObject:Lcom/dchoc/idead/isometric/IsometricObject;

    check-cast v1, Lcom/dchoc/idead/characters/NeighborCharacter;

    invoke-virtual {v1}, Lcom/dchoc/idead/characters/NeighborCharacter;->getProfile()Lcom/dchoc/idead/player/NeighborProfile;

    move-result-object v1

    invoke-virtual {v1}, Lcom/dchoc/idead/player/NeighborProfile;->isWifiFriend()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-static {v10}, Lcom/dchoc/opengl/OGL;->setAlpha(F)V

    :cond_3
    invoke-static {}, Lcom/dchoc/opengl/OGL;->popParameters()V

    :cond_4
    :goto_1
    sget-object v1, Lcom/dchoc/idead/items/AvatarItem;->DRAWING_ORDER:[I

    aget v1, v1, v4

    invoke-virtual {v5, v1}, Lcom/dchoc/idead/player/AvatarDescription;->getItem(I)Lcom/dchoc/idead/items/AvatarItem;

    move-result-object v1

    if-eqz v1, :cond_5

    invoke-virtual {v1}, Lcom/dchoc/idead/items/AvatarItem;->getGender()I

    move-result v8

    invoke-virtual {v5}, Lcom/dchoc/idead/player/AvatarDescription;->getGender()I

    move-result v9

    if-ne v8, v9, :cond_5

    invoke-virtual {p0, p1, p2, v1, v6}, Lcom/dchoc/idead/animation/PlayerAnimations;->drawItem(FFLcom/dchoc/idead/items/Item;I)V

    :cond_5
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_0

    :cond_6
    move v3, v4

    goto/16 :goto_0

    :cond_7
    const/16 v1, 0x849

    sget-object v8, Lcom/dchoc/idead/items/AvatarItem;->DRAWING_ORDER:[I

    aget v8, v8, v4

    if-ne v1, v8, :cond_4

    if-eqz v7, :cond_8

    invoke-virtual {v7}, Lcom/dchoc/idead/items/AvatarItem;->getColorModification()I

    move-result v1

    if-eq v1, v11, :cond_8

    invoke-static {}, Lcom/dchoc/opengl/OGL;->pushParameters()Lcom/dchoc/opengl/OGLParameters;

    invoke-virtual {v7}, Lcom/dchoc/idead/items/AvatarItem;->getColorModification()I

    move-result v1

    invoke-static {v1}, Lcom/dchoc/opengl/OGL;->setColorModification(I)V

    iget-object v1, p0, Lcom/dchoc/idead/animation/PlayerAnimations;->mObject:Lcom/dchoc/idead/isometric/IsometricObject;

    instance-of v1, v1, Lcom/dchoc/idead/characters/NeighborCharacter;

    if-eqz v1, :cond_8

    invoke-static {}, Lcom/dchoc/idead/GameEngineUtils;->isAtNeigborsPlace()Z

    move-result v1

    if-nez v1, :cond_8

    iget-object v1, p0, Lcom/dchoc/idead/animation/PlayerAnimations;->mObject:Lcom/dchoc/idead/isometric/IsometricObject;

    check-cast v1, Lcom/dchoc/idead/characters/NeighborCharacter;

    invoke-virtual {v1}, Lcom/dchoc/idead/characters/NeighborCharacter;->getProfile()Lcom/dchoc/idead/player/NeighborProfile;

    move-result-object v1

    invoke-virtual {v1}, Lcom/dchoc/idead/player/NeighborProfile;->isWifiFriend()Z

    move-result v1

    if-eqz v1, :cond_8

    invoke-static {v10}, Lcom/dchoc/opengl/OGL;->setAlpha(F)V

    :cond_8
    invoke-virtual {v2}, Lcom/dchoc/idead/items/PlayerItem;->getTorsoAnimations()[Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v1

    iget v8, p0, Lcom/dchoc/idead/animation/PlayerAnimations;->mAnimation:I

    invoke-static {v8, v1}, Lcom/dchoc/idead/animation/PlayerAnimations;->isValidAnimation(I[Lcom/dchoc/spriteobject/SpriteObject;)Z

    move-result v8

    if-eqz v8, :cond_9

    iget v8, p0, Lcom/dchoc/idead/animation/PlayerAnimations;->mAnimation:I

    aget-object v8, v1, v8

    invoke-virtual {v8, v6}, Lcom/dchoc/spriteobject/SpriteObject;->setElapsedTime(I)V

    iget v8, p0, Lcom/dchoc/idead/animation/PlayerAnimations;->mAnimation:I

    aget-object v1, v1, v8

    invoke-virtual {v1, p1, p2, v3}, Lcom/dchoc/spriteobject/SpriteObject;->draw(FFI)V

    :cond_9
    if-eqz v7, :cond_4

    invoke-virtual {v7}, Lcom/dchoc/idead/items/AvatarItem;->getColorModification()I

    move-result v1

    if-eq v1, v11, :cond_4

    iget-object v1, p0, Lcom/dchoc/idead/animation/PlayerAnimations;->mObject:Lcom/dchoc/idead/isometric/IsometricObject;

    instance-of v1, v1, Lcom/dchoc/idead/characters/NeighborCharacter;

    if-eqz v1, :cond_a

    invoke-static {}, Lcom/dchoc/idead/GameEngineUtils;->isAtNeigborsPlace()Z

    move-result v1

    if-nez v1, :cond_a

    iget-object v1, p0, Lcom/dchoc/idead/animation/PlayerAnimations;->mObject:Lcom/dchoc/idead/isometric/IsometricObject;

    check-cast v1, Lcom/dchoc/idead/characters/NeighborCharacter;

    invoke-virtual {v1}, Lcom/dchoc/idead/characters/NeighborCharacter;->getProfile()Lcom/dchoc/idead/player/NeighborProfile;

    move-result-object v1

    invoke-virtual {v1}, Lcom/dchoc/idead/player/NeighborProfile;->isWifiFriend()Z

    move-result v1

    if-eqz v1, :cond_a

    invoke-static {v10}, Lcom/dchoc/opengl/OGL;->setAlpha(F)V

    :cond_a
    invoke-static {}, Lcom/dchoc/opengl/OGL;->popParameters()V

    goto/16 :goto_1

    :cond_b
    invoke-virtual {v5}, Lcom/dchoc/idead/player/AvatarDescription;->getGender()I

    move-result v1

    const/16 v2, 0x2b

    if-ne v1, v2, :cond_d

    :cond_c
    :goto_2
    return-void

    :cond_d
    invoke-virtual {v0}, Lcom/dchoc/idead/characters/PlayerCharacter;->getState()I

    move-result v1

    const/4 v2, 0x5

    if-eq v1, v2, :cond_e

    invoke-virtual {v0}, Lcom/dchoc/idead/characters/PlayerCharacter;->getState()I

    move-result v0

    const/4 v1, 0x7

    if-ne v0, v1, :cond_10

    :cond_e
    iget-object v0, p0, Lcom/dchoc/idead/animation/PlayerAnimations;->mWeapon:Lcom/dchoc/idead/items/WeaponItem;

    if-eqz v0, :cond_f

    iget-object v0, p0, Lcom/dchoc/idead/animation/PlayerAnimations;->mWeapon:Lcom/dchoc/idead/items/WeaponItem;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/WeaponItem;->getID()I

    move-result v0

    if-eq v0, v12, :cond_10

    :cond_f
    invoke-static {v12}, Lcom/dchoc/idead/items/ItemManager;->getWeapon(I)Lcom/dchoc/idead/items/WeaponItem;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/items/WeaponItem;->loadAnimations()[Lcom/dchoc/spriteobject/SpriteObject;

    invoke-direct {p0, p1, p2, v0, v6}, Lcom/dchoc/idead/animation/PlayerAnimations;->drawWeapon(FFLcom/dchoc/idead/items/WeaponItem;I)V

    :cond_10
    iget-object v0, p0, Lcom/dchoc/idead/animation/PlayerAnimations;->mWeapon:Lcom/dchoc/idead/items/WeaponItem;

    if-eqz v0, :cond_c

    iget-object v0, p0, Lcom/dchoc/idead/animation/PlayerAnimations;->mWeapon:Lcom/dchoc/idead/items/WeaponItem;

    invoke-direct {p0, p1, p2, v0, v6}, Lcom/dchoc/idead/animation/PlayerAnimations;->drawWeapon(FFLcom/dchoc/idead/items/WeaponItem;I)V

    goto :goto_2
.end method

.method protected drawItem(FFLcom/dchoc/idead/items/Item;I)V
    .locals 8

    const/4 v7, 0x3

    const v6, 0x3ecccccd    # 0.4f

    const v2, -0x7f7f80

    invoke-virtual {p3}, Lcom/dchoc/idead/items/Item;->getAnimations()[Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v5

    iget v1, p0, Lcom/dchoc/idead/animation/PlayerAnimations;->mAnimation:I

    invoke-virtual {p3}, Lcom/dchoc/idead/items/Item;->getType()I

    move-result v0

    const/16 v3, 0x777

    if-ne v0, v3, :cond_3

    check-cast p3, Lcom/dchoc/idead/items/AvatarItem;

    invoke-virtual {p3}, Lcom/dchoc/idead/items/AvatarItem;->getColorModification()I

    move-result v0

    move v3, v1

    move v1, v0

    :goto_0
    iget v0, p0, Lcom/dchoc/idead/animation/PlayerAnimations;->mDirection:I

    if-ne v0, v7, :cond_4

    const/4 v0, 0x1

    move v4, v0

    :goto_1
    iget v0, p0, Lcom/dchoc/idead/animation/PlayerAnimations;->mAnimation:I

    invoke-static {v0, v5}, Lcom/dchoc/idead/animation/PlayerAnimations;->isValidAnimation(I[Lcom/dchoc/spriteobject/SpriteObject;)Z

    move-result v0

    if-eqz v0, :cond_2

    aget-object v0, v5, v3

    invoke-virtual {v0, p4}, Lcom/dchoc/spriteobject/SpriteObject;->setElapsedTime(I)V

    if-eq v1, v2, :cond_0

    invoke-static {}, Lcom/dchoc/opengl/OGL;->pushParameters()Lcom/dchoc/opengl/OGLParameters;

    invoke-static {v1}, Lcom/dchoc/opengl/OGL;->setColorModification(I)V

    iget-object v0, p0, Lcom/dchoc/idead/animation/PlayerAnimations;->mObject:Lcom/dchoc/idead/isometric/IsometricObject;

    instance-of v0, v0, Lcom/dchoc/idead/characters/NeighborCharacter;

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/dchoc/idead/GameEngineUtils;->isAtNeigborsPlace()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/animation/PlayerAnimations;->mObject:Lcom/dchoc/idead/isometric/IsometricObject;

    check-cast v0, Lcom/dchoc/idead/characters/NeighborCharacter;

    invoke-virtual {v0}, Lcom/dchoc/idead/characters/NeighborCharacter;->getProfile()Lcom/dchoc/idead/player/NeighborProfile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/player/NeighborProfile;->isWifiFriend()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {v6}, Lcom/dchoc/opengl/OGL;->setAlpha(F)V

    :cond_0
    aget-object v0, v5, v3

    invoke-virtual {v0, p1, p2, v4}, Lcom/dchoc/spriteobject/SpriteObject;->draw(FFI)V

    if-eq v1, v2, :cond_2

    iget-object v0, p0, Lcom/dchoc/idead/animation/PlayerAnimations;->mObject:Lcom/dchoc/idead/isometric/IsometricObject;

    instance-of v0, v0, Lcom/dchoc/idead/characters/NeighborCharacter;

    if-eqz v0, :cond_1

    invoke-static {}, Lcom/dchoc/idead/GameEngineUtils;->isAtNeigborsPlace()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/dchoc/idead/animation/PlayerAnimations;->mObject:Lcom/dchoc/idead/isometric/IsometricObject;

    check-cast v0, Lcom/dchoc/idead/characters/NeighborCharacter;

    invoke-virtual {v0}, Lcom/dchoc/idead/characters/NeighborCharacter;->getProfile()Lcom/dchoc/idead/player/NeighborProfile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/player/NeighborProfile;->isWifiFriend()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {v6}, Lcom/dchoc/opengl/OGL;->setAlpha(F)V

    :cond_1
    invoke-static {}, Lcom/dchoc/opengl/OGL;->popParameters()V

    :cond_2
    return-void

    :cond_3
    invoke-virtual {p3}, Lcom/dchoc/idead/items/Item;->getType()I

    move-result v0

    const/16 v3, 0x773

    if-ne v0, v3, :cond_7

    iget-object v0, p0, Lcom/dchoc/idead/animation/PlayerAnimations;->mObject:Lcom/dchoc/idead/isometric/IsometricObject;

    check-cast v0, Lcom/dchoc/idead/characters/PlayerCharacter;

    invoke-virtual {v0}, Lcom/dchoc/idead/characters/PlayerCharacter;->getAvatar()Lcom/dchoc/idead/player/AvatarDescription;

    move-result-object v3

    invoke-virtual {v0}, Lcom/dchoc/idead/characters/PlayerCharacter;->getState()I

    move-result v0

    const/16 v4, 0xd

    if-ne v0, v4, :cond_6

    invoke-virtual {p0, v7}, Lcom/dchoc/idead/animation/PlayerAnimations;->getAnimationIndex(I)I

    move-result v0

    :goto_2
    invoke-virtual {v3}, Lcom/dchoc/idead/player/AvatarDescription;->getGender()I

    move-result v1

    const/16 v3, 0x782

    if-ne v1, v3, :cond_5

    array-length v1, v5

    shr-int/lit8 v1, v1, 0x1

    add-int/2addr v1, v0

    move v3, v1

    move v1, v2

    goto/16 :goto_0

    :cond_4
    const/4 v0, 0x0

    move v4, v0

    goto/16 :goto_1

    :cond_5
    move v1, v2

    move v3, v0

    goto/16 :goto_0

    :cond_6
    move v0, v1

    goto :goto_2

    :cond_7
    move v3, v1

    move v1, v2

    goto/16 :goto_0
.end method

.method public init(Lcom/dchoc/idead/isometric/IsometricObject;)V
    .locals 1

    invoke-super {p0, p1}, Lcom/dchoc/idead/animation/CharacterAnimations;->init(Lcom/dchoc/idead/isometric/IsometricObject;)V

    invoke-direct {p0}, Lcom/dchoc/idead/animation/PlayerAnimations;->loadItems()V

    const/4 v0, 0x0

    iput v0, p0, Lcom/dchoc/idead/animation/PlayerAnimations;->mCurrentWeaponFrame:I

    return-void
.end method

.method public remove()V
    .locals 0

    invoke-super {p0}, Lcom/dchoc/idead/animation/CharacterAnimations;->remove()V

    invoke-direct {p0}, Lcom/dchoc/idead/animation/PlayerAnimations;->unloadItems()V

    return-void
.end method
