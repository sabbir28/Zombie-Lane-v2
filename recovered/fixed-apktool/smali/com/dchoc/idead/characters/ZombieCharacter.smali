.class public Lcom/dchoc/idead/characters/ZombieCharacter;
.super Lcom/dchoc/idead/characters/CharacterObject;


# static fields
.field public static final ANIMATIONS_COUNT:I = 0xc

.field public static final ANIMATION_ATTACK:I = 0x2

.field public static final ANIMATION_DEATH:I = 0x7

.field public static final ANIMATION_DEATH_ELECTRICITY:I = 0x9

.field public static final ANIMATION_DEATH_FIRE:I = 0x8

.field public static final ANIMATION_DEATH_ICE:I = 0xa

.field public static final ANIMATION_HIT:I = 0x3

.field public static final ANIMATION_HIT_ELECTRICITY:I = 0x5

.field public static final ANIMATION_HIT_FIRE:I = 0x4

.field public static final ANIMATION_HIT_ICE:I = 0x6

.field public static final ANIMATION_IDLE:I = 0x0

.field public static final ANIMATION_RESPAWN:I = 0xb

.field public static final ANIMATION_WALK:I = 0x1

.field private static smAlertedAnimation:Lcom/dchoc/spriteobject/SpriteObject;

.field private static smAnimationLoaded:Z


# instance fields
.field private mFollowing:Z

.field private mFreezed:Z

.field private mHitWeapon:Lcom/dchoc/idead/items/WeaponItem;

.field private mLogicTimer:I

.field private mNextAction:I

.field private mSpawnID:I

.field private mTargetCrop:Lcom/dchoc/idead/objects/FarmingObject;

.field private mTargetFence:Lcom/dchoc/idead/objects/FenceObject;

.field private mTryHitPlayer:Z


# direct methods
.method public constructor <init>(Lcom/dchoc/idead/isometric/IsometricScene;)V
    .locals 3

    const/4 v2, 0x1

    const/4 v0, 0x2

    invoke-direct {p0, p1, v0}, Lcom/dchoc/idead/characters/CharacterObject;-><init>(Lcom/dchoc/idead/isometric/IsometricScene;I)V

    sget-boolean v0, Lcom/dchoc/idead/characters/ZombieCharacter;->smAnimationLoaded:Z

    if-nez v0, :cond_0

    const v0, 0x1055c

    iget v1, p0, Lcom/dchoc/idead/characters/ZombieCharacter;->mGfxProfile:I

    invoke-static {v0, v1}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(II)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    sput-object v0, Lcom/dchoc/idead/characters/ZombieCharacter;->smAlertedAnimation:Lcom/dchoc/spriteobject/SpriteObject;

    sget-object v0, Lcom/dchoc/idead/characters/ZombieCharacter;->smAlertedAnimation:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, v2}, Lcom/dchoc/spriteobject/SpriteObject;->setLooping(I)V

    sput-boolean v2, Lcom/dchoc/idead/characters/ZombieCharacter;->smAnimationLoaded:Z

    :cond_0
    return-void
.end method

.method private canFollow()Z
    .locals 4

    const/4 v2, 0x0

    const/4 v1, 0x1

    invoke-static {}, Lcom/dchoc/idead/GameEngine;->getInstance()Lcom/dchoc/idead/GameEngine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/GameEngine;->isVisitingNeighbor()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-virtual {v0}, Lcom/dchoc/idead/GameEngine;->getNeighbor()Lcom/dchoc/idead/player/NeighborProfile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/player/NeighborProfile;->getType()I

    move-result v0

    const/16 v3, 0x9d2

    if-eq v0, v3, :cond_0

    move v0, v1

    :goto_0
    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/dchoc/idead/characters/ZombieCharacter;->isZombieBoss()Z

    move-result v0

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/dchoc/idead/characters/ZombieCharacter;->mFreezed:Z

    if-nez v0, :cond_1

    :goto_1
    return v1

    :cond_0
    move v0, v2

    goto :goto_0

    :cond_1
    move v1, v2

    goto :goto_1

    :cond_2
    move v0, v1

    goto :goto_0
.end method

.method private canMove()Z
    .locals 4

    const/4 v2, 0x0

    const/4 v1, 0x1

    invoke-static {}, Lcom/dchoc/idead/GameEngine;->getInstance()Lcom/dchoc/idead/GameEngine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/GameEngine;->isVisitingNeighbor()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-virtual {v0}, Lcom/dchoc/idead/GameEngine;->getNeighbor()Lcom/dchoc/idead/player/NeighborProfile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/player/NeighborProfile;->getType()I

    move-result v0

    const/16 v3, 0x9d2

    if-eq v0, v3, :cond_0

    move v0, v1

    :goto_0
    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/dchoc/idead/characters/ZombieCharacter;->isZombieBoss()Z

    move-result v0

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/dchoc/idead/characters/ZombieCharacter;->mFreezed:Z

    if-nez v0, :cond_1

    :goto_1
    return v1

    :cond_0
    move v0, v2

    goto :goto_0

    :cond_1
    move v1, v2

    goto :goto_1

    :cond_2
    move v0, v1

    goto :goto_0
.end method

.method private tryAttackCrops(Z)Z
    .locals 10

    const/4 v2, 0x0

    const/4 v4, -0x1

    const/4 v1, 0x1

    iget-object v0, p0, Lcom/dchoc/idead/characters/ZombieCharacter;->mTile:Lcom/dchoc/idead/isometric/IsometricTile;

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/dchoc/idead/characters/ZombieCharacter;->mTile:Lcom/dchoc/idead/isometric/IsometricTile;

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricTile;->getColumn()I

    move-result v6

    iget-object v0, p0, Lcom/dchoc/idead/characters/ZombieCharacter;->mTile:Lcom/dchoc/idead/isometric/IsometricTile;

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricTile;->getRow()I

    move-result v7

    move v5, v4

    :goto_0
    if-ge v5, v1, :cond_4

    move v3, v4

    :goto_1
    if-ge v3, v1, :cond_3

    iget-object v0, p0, Lcom/dchoc/idead/characters/ZombieCharacter;->mScene:Lcom/dchoc/idead/isometric/IsometricScene;

    add-int v8, v6, v5

    add-int v9, v7, v3

    invoke-virtual {v0, v8, v9}, Lcom/dchoc/idead/isometric/IsometricScene;->getTile(II)Lcom/dchoc/idead/isometric/IsometricTile;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricTile;->hasCrop()Z

    move-result v8

    if-eqz v8, :cond_2

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricTile;->getCrop()Lcom/dchoc/idead/objects/FarmingObject;

    move-result-object v8

    invoke-virtual {v8}, Lcom/dchoc/idead/objects/FarmingObject;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_2

    invoke-virtual {v8}, Lcom/dchoc/idead/objects/FarmingObject;->getItem()Lcom/dchoc/idead/items/Item;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/items/FarmingItem;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/FarmingItem;->canWither()Z

    move-result v0

    if-eqz v0, :cond_2

    if-eqz p1, :cond_0

    if-eqz p1, :cond_2

    const/16 v0, 0x64

    invoke-static {v2, v0}, Lcom/dchoc/toolkit/ToolkitHelpers;->getRandomInt(II)I

    move-result v0

    const/16 v9, 0x28

    if-ge v0, v9, :cond_2

    :cond_0
    iget-object v0, p0, Lcom/dchoc/idead/characters/ZombieCharacter;->mTargetCrop:Lcom/dchoc/idead/objects/FarmingObject;

    if-eq v8, v0, :cond_1

    invoke-virtual {v8, p0}, Lcom/dchoc/idead/objects/FarmingObject;->attack(Lcom/dchoc/idead/characters/ZombieCharacter;)V

    :cond_1
    iput-object v8, p0, Lcom/dchoc/idead/characters/ZombieCharacter;->mTargetCrop:Lcom/dchoc/idead/objects/FarmingObject;

    iget-object v0, p0, Lcom/dchoc/idead/characters/ZombieCharacter;->mTargetCrop:Lcom/dchoc/idead/objects/FarmingObject;

    invoke-virtual {v0, v1}, Lcom/dchoc/idead/objects/FarmingObject;->fix(Z)V

    invoke-virtual {v8}, Lcom/dchoc/idead/objects/FarmingObject;->getX()F

    move-result v0

    invoke-virtual {v8}, Lcom/dchoc/idead/objects/FarmingObject;->getY()F

    move-result v2

    invoke-virtual {p0, v0, v2}, Lcom/dchoc/idead/characters/ZombieCharacter;->turnTo(FF)V

    invoke-virtual {p0}, Lcom/dchoc/idead/characters/ZombieCharacter;->attack()V

    move v0, v1

    :goto_2
    return v0

    :cond_2
    add-int/lit8 v0, v3, 0x1

    move v3, v0

    goto :goto_1

    :cond_3
    add-int/lit8 v0, v5, 0x1

    move v5, v0

    goto :goto_0

    :cond_4
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/dchoc/idead/characters/ZombieCharacter;->mTargetCrop:Lcom/dchoc/idead/objects/FarmingObject;

    move v0, v2

    goto :goto_2
.end method

.method private tryAttackFences()Z
    .locals 10

    const/4 v1, 0x0

    const/4 v3, -0x1

    const/4 v0, 0x1

    iget-object v2, p0, Lcom/dchoc/idead/characters/ZombieCharacter;->mTile:Lcom/dchoc/idead/isometric/IsometricTile;

    if-eqz v2, :cond_2

    iget-object v2, p0, Lcom/dchoc/idead/characters/ZombieCharacter;->mTile:Lcom/dchoc/idead/isometric/IsometricTile;

    invoke-virtual {v2}, Lcom/dchoc/idead/isometric/IsometricTile;->getColumn()I

    move-result v5

    iget-object v2, p0, Lcom/dchoc/idead/characters/ZombieCharacter;->mTile:Lcom/dchoc/idead/isometric/IsometricTile;

    invoke-virtual {v2}, Lcom/dchoc/idead/isometric/IsometricTile;->getRow()I

    move-result v6

    move v4, v3

    :goto_0
    if-ge v4, v0, :cond_2

    move v2, v3

    :goto_1
    if-ge v2, v0, :cond_1

    iget-object v7, p0, Lcom/dchoc/idead/characters/ZombieCharacter;->mScene:Lcom/dchoc/idead/isometric/IsometricScene;

    add-int v8, v5, v4

    add-int v9, v6, v2

    invoke-virtual {v7, v8, v9}, Lcom/dchoc/idead/isometric/IsometricScene;->getTile(II)Lcom/dchoc/idead/isometric/IsometricTile;

    move-result-object v7

    if-eqz v7, :cond_0

    invoke-virtual {v7}, Lcom/dchoc/idead/isometric/IsometricTile;->hasFence()Z

    move-result v8

    if-eqz v8, :cond_0

    invoke-virtual {v7}, Lcom/dchoc/idead/isometric/IsometricTile;->getFence()Lcom/dchoc/idead/objects/FenceObject;

    move-result-object v7

    const/16 v8, 0x64

    invoke-static {v1, v8}, Lcom/dchoc/toolkit/ToolkitHelpers;->getRandomInt(II)I

    move-result v8

    const/16 v9, 0x28

    if-ge v8, v9, :cond_0

    iput-object v7, p0, Lcom/dchoc/idead/characters/ZombieCharacter;->mTargetFence:Lcom/dchoc/idead/objects/FenceObject;

    iget-object v1, p0, Lcom/dchoc/idead/characters/ZombieCharacter;->mTargetFence:Lcom/dchoc/idead/objects/FenceObject;

    invoke-virtual {v1, v0}, Lcom/dchoc/idead/objects/FenceObject;->fix(Z)V

    invoke-virtual {v7}, Lcom/dchoc/idead/objects/FenceObject;->getX()F

    move-result v1

    invoke-virtual {v7}, Lcom/dchoc/idead/objects/FenceObject;->getY()F

    move-result v2

    invoke-virtual {p0, v1, v2}, Lcom/dchoc/idead/characters/ZombieCharacter;->turnTo(FF)V

    invoke-virtual {p0}, Lcom/dchoc/idead/characters/ZombieCharacter;->attack()V

    :goto_2
    return v0

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_1
    add-int/lit8 v2, v4, 0x1

    move v4, v2

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/dchoc/idead/characters/ZombieCharacter;->mTargetFence:Lcom/dchoc/idead/objects/FenceObject;

    move v0, v1

    goto :goto_2
.end method


# virtual methods
.method public alert()V
    .locals 3

    const/4 v2, 0x1

    invoke-direct {p0}, Lcom/dchoc/idead/characters/ZombieCharacter;->canFollow()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/dchoc/idead/characters/ZombieCharacter;->mScene:Lcom/dchoc/idead/isometric/IsometricScene;

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricScene;->getPlayer()Lcom/dchoc/idead/characters/PlayerCharacter;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/characters/PlayerCharacter;->getX()F

    move-result v1

    invoke-virtual {v0}, Lcom/dchoc/idead/characters/PlayerCharacter;->getY()F

    move-result v0

    invoke-virtual {p0, v1, v0}, Lcom/dchoc/idead/characters/ZombieCharacter;->moveTo(FF)Z

    move-result v0

    if-nez v0, :cond_0

    :goto_0
    return-void

    :cond_0
    invoke-virtual {p0, v2}, Lcom/dchoc/idead/characters/ZombieCharacter;->setFollowing(Z)V

    invoke-virtual {p0}, Lcom/dchoc/idead/characters/ZombieCharacter;->resetTargetCrop()V

    :cond_1
    invoke-virtual {p0, v2}, Lcom/dchoc/idead/characters/ZombieCharacter;->setAlerted(Z)V

    goto :goto_0
.end method

.method public attack()V
    .locals 1

    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/characters/ZombieCharacter;->changeState(I)V

    return-void
.end method

.method public canInteractWith(Lcom/dchoc/idead/characters/PlayerCharacter;)Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method protected changeState(I)V
    .locals 6

    const/16 v5, 0x83c

    const/4 v3, 0x7

    const/4 v2, 0x3

    const/4 v1, 0x1

    const/4 v4, 0x0

    iget v0, p0, Lcom/dchoc/idead/characters/ZombieCharacter;->mState:I

    if-ne v0, v1, :cond_0

    if-eq p1, v1, :cond_0

    invoke-virtual {p0}, Lcom/dchoc/idead/characters/ZombieCharacter;->resetSpeed()V

    :cond_0
    packed-switch p1, :pswitch_data_0

    :cond_1
    :goto_0
    :pswitch_0
    iput p1, p0, Lcom/dchoc/idead/characters/ZombieCharacter;->mState:I

    return-void

    :pswitch_1
    iget-object v0, p0, Lcom/dchoc/idead/characters/ZombieCharacter;->mAnimations:Lcom/dchoc/idead/animation/Animations;

    invoke-virtual {v0, v4, v1}, Lcom/dchoc/idead/animation/Animations;->changeAnimation(IZ)V

    goto :goto_0

    :pswitch_2
    iget-object v0, p0, Lcom/dchoc/idead/characters/ZombieCharacter;->mAnimations:Lcom/dchoc/idead/animation/Animations;

    invoke-virtual {v0, v1, v1}, Lcom/dchoc/idead/animation/Animations;->changeAnimation(IZ)V

    goto :goto_0

    :pswitch_3
    iget-object v0, p0, Lcom/dchoc/idead/characters/ZombieCharacter;->mAnimations:Lcom/dchoc/idead/animation/Animations;

    const/4 v1, 0x2

    invoke-virtual {v0, v1, v4}, Lcom/dchoc/idead/animation/Animations;->changeAnimation(IZ)V

    goto :goto_0

    :pswitch_4
    invoke-virtual {p0}, Lcom/dchoc/idead/characters/ZombieCharacter;->isAlive()Z

    move-result v0

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/dchoc/idead/characters/ZombieCharacter;->mHitWeapon:Lcom/dchoc/idead/items/WeaponItem;

    if-eqz v0, :cond_a

    iget-object v0, p0, Lcom/dchoc/idead/characters/ZombieCharacter;->mHitWeapon:Lcom/dchoc/idead/items/WeaponItem;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/WeaponItem;->getDamageType()I

    move-result v0

    const/16 v1, 0x83e

    if-ne v0, v1, :cond_2

    const/4 v0, 0x4

    move v1, v0

    :goto_1
    iget-object v0, p0, Lcom/dchoc/idead/characters/ZombieCharacter;->mAnimations:Lcom/dchoc/idead/animation/Animations;

    check-cast v0, Lcom/dchoc/idead/animation/ZombieAnimations;

    invoke-virtual {v0, v1}, Lcom/dchoc/idead/animation/ZombieAnimations;->hasAnimation(I)Z

    move-result v0

    if-nez v0, :cond_9

    :goto_2
    iget-object v0, p0, Lcom/dchoc/idead/characters/ZombieCharacter;->mAnimations:Lcom/dchoc/idead/animation/Animations;

    invoke-virtual {v0, v2, v4}, Lcom/dchoc/idead/animation/Animations;->changeAnimation(IZ)V

    goto :goto_0

    :cond_2
    iget-object v0, p0, Lcom/dchoc/idead/characters/ZombieCharacter;->mHitWeapon:Lcom/dchoc/idead/items/WeaponItem;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/WeaponItem;->getDamageType()I

    move-result v0

    if-ne v0, v5, :cond_3

    const/4 v0, 0x5

    move v1, v0

    goto :goto_1

    :cond_3
    iget-object v0, p0, Lcom/dchoc/idead/characters/ZombieCharacter;->mHitWeapon:Lcom/dchoc/idead/items/WeaponItem;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/WeaponItem;->getDamageType()I

    move-result v0

    const/16 v1, 0x840

    if-ne v0, v1, :cond_a

    const/4 v0, 0x6

    move v1, v0

    goto :goto_1

    :cond_4
    iget-object v0, p0, Lcom/dchoc/idead/characters/ZombieCharacter;->mHitWeapon:Lcom/dchoc/idead/items/WeaponItem;

    if-eqz v0, :cond_8

    iget-object v0, p0, Lcom/dchoc/idead/characters/ZombieCharacter;->mHitWeapon:Lcom/dchoc/idead/items/WeaponItem;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/WeaponItem;->getDamageType()I

    move-result v0

    const/16 v1, 0x83e

    if-ne v0, v1, :cond_5

    const/16 v0, 0x8

    move v1, v0

    :goto_3
    iget-object v0, p0, Lcom/dchoc/idead/characters/ZombieCharacter;->mAnimations:Lcom/dchoc/idead/animation/Animations;

    check-cast v0, Lcom/dchoc/idead/animation/ZombieAnimations;

    invoke-virtual {v0, v1}, Lcom/dchoc/idead/animation/ZombieAnimations;->hasAnimation(I)Z

    move-result v0

    if-nez v0, :cond_7

    :goto_4
    iget-object v0, p0, Lcom/dchoc/idead/characters/ZombieCharacter;->mAnimations:Lcom/dchoc/idead/animation/Animations;

    invoke-virtual {v0, v3, v4}, Lcom/dchoc/idead/animation/Animations;->changeAnimation(IZ)V

    iget-boolean v0, p0, Lcom/dchoc/idead/characters/ZombieCharacter;->mAlerted:Z

    if-eqz v0, :cond_1

    iput-boolean v4, p0, Lcom/dchoc/idead/characters/ZombieCharacter;->mAlerted:Z

    iget-object v0, p0, Lcom/dchoc/idead/characters/ZombieCharacter;->mScene:Lcom/dchoc/idead/isometric/IsometricScene;

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricScene;->setUpdateAlertedObjects()V

    goto :goto_0

    :cond_5
    iget-object v0, p0, Lcom/dchoc/idead/characters/ZombieCharacter;->mHitWeapon:Lcom/dchoc/idead/items/WeaponItem;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/WeaponItem;->getDamageType()I

    move-result v0

    if-ne v0, v5, :cond_6

    const/16 v0, 0x9

    move v1, v0

    goto :goto_3

    :cond_6
    iget-object v0, p0, Lcom/dchoc/idead/characters/ZombieCharacter;->mHitWeapon:Lcom/dchoc/idead/items/WeaponItem;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/WeaponItem;->getDamageType()I

    move-result v0

    const/16 v1, 0x840

    if-ne v0, v1, :cond_8

    const/16 v0, 0xa

    move v1, v0

    goto :goto_3

    :pswitch_5
    iget-object v0, p0, Lcom/dchoc/idead/characters/ZombieCharacter;->mAnimations:Lcom/dchoc/idead/animation/Animations;

    const/16 v1, 0xb

    invoke-virtual {v0, v1, v4}, Lcom/dchoc/idead/animation/Animations;->changeAnimation(IZ)V

    goto/16 :goto_0

    :cond_7
    move v3, v1

    goto :goto_4

    :cond_8
    move v1, v3

    goto :goto_3

    :cond_9
    move v2, v1

    goto :goto_2

    :cond_a
    move v1, v2

    goto :goto_1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_2
        :pswitch_3
        :pswitch_0
        :pswitch_4
        :pswitch_0
        :pswitch_5
    .end packed-switch
.end method

.method public doDraw(Lcom/dchoc/idead/isometric/Camera;)V
    .locals 4

    invoke-super {p0, p1}, Lcom/dchoc/idead/characters/CharacterObject;->doDraw(Lcom/dchoc/idead/isometric/Camera;)V

    iget-object v0, p0, Lcom/dchoc/idead/characters/ZombieCharacter;->mToScreen:Lcom/dchoc/math/Vec2;

    invoke-virtual {v0}, Lcom/dchoc/math/Vec2;->getX()F

    move-result v0

    invoke-virtual {p1}, Lcom/dchoc/idead/isometric/Camera;->getX()F

    move-result v1

    sub-float/2addr v0, v1

    iget-object v1, p0, Lcom/dchoc/idead/characters/ZombieCharacter;->mToScreen:Lcom/dchoc/math/Vec2;

    invoke-virtual {v1}, Lcom/dchoc/math/Vec2;->getY()F

    move-result v1

    invoke-virtual {p1}, Lcom/dchoc/idead/isometric/Camera;->getY()F

    move-result v2

    sub-float/2addr v1, v2

    iget-boolean v2, p0, Lcom/dchoc/idead/characters/ZombieCharacter;->mAlerted:Z

    if-eqz v2, :cond_0

    sget-object v2, Lcom/dchoc/idead/characters/ZombieCharacter;->smAlertedAnimation:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-static {}, Lcom/dchoc/idead/animation/AnimationsManager;->getTimer()I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/dchoc/spriteobject/SpriteObject;->setElapsedTime(I)V

    sget-object v2, Lcom/dchoc/idead/characters/ZombieCharacter;->smAlertedAnimation:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v2, v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;->draw(FF)V

    :cond_0
    invoke-static {}, Lcom/dchoc/idead/tutorial/TutorialFlow;->isCompleted()Z

    move-result v2

    if-nez v2, :cond_1

    invoke-static {}, Lcom/dchoc/idead/tutorial/TutorialFlow;->isCollectingRewards()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-virtual {p0}, Lcom/dchoc/idead/characters/ZombieCharacter;->isAlive()Z

    move-result v2

    if-eqz v2, :cond_1

    float-to-int v0, v0

    float-to-int v1, v1

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lcom/dchoc/idead/tutorial/TutorialFlow;->drawArrow(III)V

    :cond_1
    return-void
.end method

.method public eventRecieved(I)V
    .locals 6

    const/4 v5, 0x1

    const/4 v4, 0x0

    const/4 v3, 0x0

    invoke-super {p0, p1}, Lcom/dchoc/idead/characters/CharacterObject;->eventRecieved(I)V

    iget-object v0, p0, Lcom/dchoc/idead/characters/ZombieCharacter;->mItem:Lcom/dchoc/idead/items/Item;

    check-cast v0, Lcom/dchoc/idead/items/ZombieItem;

    packed-switch p1, :pswitch_data_0

    :cond_0
    :goto_0
    :pswitch_0
    return-void

    :pswitch_1
    iget-object v1, p0, Lcom/dchoc/idead/characters/ZombieCharacter;->mScene:Lcom/dchoc/idead/isometric/IsometricScene;

    invoke-virtual {v1}, Lcom/dchoc/idead/isometric/IsometricScene;->getPlayer()Lcom/dchoc/idead/characters/PlayerCharacter;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/dchoc/idead/isometric/IsometricUtils;->calculateDistance(Lcom/dchoc/idead/isometric/IsometricObject;Lcom/dchoc/idead/isometric/IsometricObject;)I

    move-result v1

    invoke-virtual {p0}, Lcom/dchoc/idead/characters/ZombieCharacter;->isZombieBoss()Z

    move-result v2

    if-nez v2, :cond_1

    invoke-virtual {p0}, Lcom/dchoc/idead/characters/ZombieCharacter;->isAlerted()Z

    move-result v2

    if-eqz v2, :cond_1

    const/16 v2, 0x8

    if-lt v1, v2, :cond_1

    invoke-virtual {p0, v3}, Lcom/dchoc/idead/characters/ZombieCharacter;->setAlerted(Z)V

    invoke-virtual {p0}, Lcom/dchoc/idead/characters/ZombieCharacter;->isFollowing()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0, v3}, Lcom/dchoc/idead/characters/ZombieCharacter;->setFollowing(Z)V

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Lcom/dchoc/idead/characters/ZombieCharacter;->isZombieBoss()Z

    move-result v2

    if-nez v2, :cond_4

    invoke-virtual {p0}, Lcom/dchoc/idead/characters/ZombieCharacter;->isFollowing()Z

    move-result v2

    if-eqz v2, :cond_4

    iget-object v0, p0, Lcom/dchoc/idead/characters/ZombieCharacter;->mScene:Lcom/dchoc/idead/isometric/IsometricScene;

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricScene;->getPlayer()Lcom/dchoc/idead/characters/PlayerCharacter;

    move-result-object v0

    if-gt v1, v5, :cond_3

    iget-object v1, p0, Lcom/dchoc/idead/characters/ZombieCharacter;->mSpeed:Lcom/dchoc/math/Vec2;

    invoke-virtual {v1, v4, v4}, Lcom/dchoc/math/Vec2;->set(FF)V

    invoke-virtual {v0}, Lcom/dchoc/idead/characters/PlayerCharacter;->getX()F

    move-result v1

    invoke-virtual {v0}, Lcom/dchoc/idead/characters/PlayerCharacter;->getY()F

    move-result v0

    invoke-virtual {p0, v1, v0}, Lcom/dchoc/idead/characters/ZombieCharacter;->turnTo(FF)V

    invoke-virtual {p0}, Lcom/dchoc/idead/characters/ZombieCharacter;->tryHitPlayer()V

    :cond_2
    :goto_1
    iget-object v0, p0, Lcom/dchoc/idead/characters/ZombieCharacter;->mScene:Lcom/dchoc/idead/isometric/IsometricScene;

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricScene;->setUpdateAlertedObjects()V

    invoke-virtual {p0}, Lcom/dchoc/idead/characters/ZombieCharacter;->resetTargetCrop()V

    goto :goto_0

    :cond_3
    invoke-virtual {v0}, Lcom/dchoc/idead/characters/PlayerCharacter;->getTile()Lcom/dchoc/idead/isometric/IsometricTile;

    move-result-object v1

    iget-object v2, p0, Lcom/dchoc/idead/characters/ZombieCharacter;->mScene:Lcom/dchoc/idead/isometric/IsometricScene;

    iget-object v3, p0, Lcom/dchoc/idead/characters/ZombieCharacter;->mTargetPosition:Lcom/dchoc/math/Vec2;

    invoke-virtual {v3}, Lcom/dchoc/math/Vec2;->getX()F

    move-result v3

    iget-object v4, p0, Lcom/dchoc/idead/characters/ZombieCharacter;->mTargetPosition:Lcom/dchoc/math/Vec2;

    invoke-virtual {v4}, Lcom/dchoc/math/Vec2;->getY()F

    move-result v4

    invoke-virtual {v2, v3, v4}, Lcom/dchoc/idead/isometric/IsometricScene;->getTileAt(FF)Lcom/dchoc/idead/isometric/IsometricTile;

    move-result-object v2

    if-eq v1, v2, :cond_2

    invoke-virtual {v0}, Lcom/dchoc/idead/characters/PlayerCharacter;->getX()F

    move-result v1

    invoke-virtual {v0}, Lcom/dchoc/idead/characters/PlayerCharacter;->getY()F

    move-result v0

    invoke-virtual {p0, v1, v0}, Lcom/dchoc/idead/characters/ZombieCharacter;->moveTo(FF)Z

    goto :goto_1

    :cond_4
    invoke-virtual {p0}, Lcom/dchoc/idead/characters/ZombieCharacter;->isZombieBoss()Z

    move-result v2

    if-nez v2, :cond_5

    const/4 v2, 0x3

    if-gt v1, v2, :cond_5

    invoke-virtual {p0}, Lcom/dchoc/idead/characters/ZombieCharacter;->alert()V

    goto/16 :goto_0

    :cond_5
    invoke-virtual {v0}, Lcom/dchoc/idead/items/ZombieItem;->isZombieBoss()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-direct {p0}, Lcom/dchoc/idead/characters/ZombieCharacter;->tryAttackFences()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-direct {p0, v5}, Lcom/dchoc/idead/characters/ZombieCharacter;->tryAttackCrops(Z)Z

    goto/16 :goto_0

    :pswitch_2
    invoke-virtual {p0}, Lcom/dchoc/idead/characters/ZombieCharacter;->isFollowing()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0, v3}, Lcom/dchoc/idead/characters/ZombieCharacter;->setAlerted(Z)V

    invoke-virtual {p0, v3}, Lcom/dchoc/idead/characters/ZombieCharacter;->setFollowing(Z)V

    invoke-direct {p0}, Lcom/dchoc/idead/characters/ZombieCharacter;->tryAttackFences()Z

    goto/16 :goto_0

    nop

    :pswitch_data_0
    .packed-switch 0x3
        :pswitch_0
        :pswitch_2
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method public getSpawnID()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/characters/ZombieCharacter;->mSpawnID:I

    return v0
.end method

.method public getTargetCrop()Lcom/dchoc/idead/objects/FarmingObject;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/characters/ZombieCharacter;->mTargetCrop:Lcom/dchoc/idead/objects/FarmingObject;

    return-object v0
.end method

.method public hit(Lcom/dchoc/idead/items/WeaponItem;)V
    .locals 2

    iput-object p1, p0, Lcom/dchoc/idead/characters/ZombieCharacter;->mHitWeapon:Lcom/dchoc/idead/items/WeaponItem;

    const/4 v0, 0x4

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/characters/ZombieCharacter;->changeState(I)V

    invoke-virtual {p0}, Lcom/dchoc/idead/characters/ZombieCharacter;->isAlive()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/dchoc/idead/characters/ZombieCharacter;->getTile()Lcom/dchoc/idead/isometric/IsometricTile;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricTile;->getCrop()Lcom/dchoc/idead/objects/FarmingObject;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/dchoc/idead/objects/FarmingObject;->isAttacked()Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/dchoc/idead/objects/FarmingObject;->setAttacked(Z)V

    :cond_0
    return-void
.end method

.method public idle()V
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/characters/ZombieCharacter;->changeState(I)V

    return-void
.end method

.method public init(FFLcom/dchoc/idead/items/ZombieItem;)V
    .locals 8

    const/4 v7, 0x0

    const/4 v6, 0x0

    invoke-static {}, Lcom/dchoc/idead/tuner/Tuner;->getZombieSpeed()F

    move-result v4

    invoke-virtual {p3}, Lcom/dchoc/idead/items/ZombieItem;->getMaxHealth()I

    move-result v5

    move-object v0, p0

    move v1, p1

    move v2, p2

    move-object v3, p3

    invoke-super/range {v0 .. v5}, Lcom/dchoc/idead/characters/CharacterObject;->init(FFLcom/dchoc/idead/items/Item;FI)V

    iput-boolean v6, p0, Lcom/dchoc/idead/characters/ZombieCharacter;->mFreezed:Z

    iput-boolean v6, p0, Lcom/dchoc/idead/characters/ZombieCharacter;->mFollowing:Z

    iput-boolean v6, p0, Lcom/dchoc/idead/characters/ZombieCharacter;->mTryHitPlayer:Z

    iput-object v7, p0, Lcom/dchoc/idead/characters/ZombieCharacter;->mTargetFence:Lcom/dchoc/idead/objects/FenceObject;

    iput-object v7, p0, Lcom/dchoc/idead/characters/ZombieCharacter;->mTargetCrop:Lcom/dchoc/idead/objects/FarmingObject;

    iput v6, p0, Lcom/dchoc/idead/characters/ZombieCharacter;->mLogicTimer:I

    const/4 v0, -0x1

    iput v0, p0, Lcom/dchoc/idead/characters/ZombieCharacter;->mSpawnID:I

    const/16 v0, 0x1388

    const/16 v1, 0x2710

    invoke-static {v0, v1}, Lcom/dchoc/toolkit/ToolkitHelpers;->getRandomInt(II)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/characters/ZombieCharacter;->mNextAction:I

    invoke-virtual {p3}, Lcom/dchoc/idead/items/ZombieItem;->isZombieBoss()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/dchoc/idead/characters/ZombieCharacter;->alert()V

    :cond_0
    return-void
.end method

.method public interactWith(Lcom/dchoc/idead/characters/PlayerCharacter;)Lcom/dchoc/idead/actions/Action;
    .locals 1

    const/4 v0, 0x2

    invoke-virtual {p1, v0, p0}, Lcom/dchoc/idead/characters/PlayerCharacter;->addAction(ILcom/dchoc/idead/isometric/IsometricObject;)Lcom/dchoc/idead/actions/Action;

    move-result-object v0

    return-object v0
.end method

.method public isFollowing()Z
    .locals 1

    iget-boolean v0, p0, Lcom/dchoc/idead/characters/ZombieCharacter;->mFollowing:Z

    return v0
.end method

.method public isFreezed()Z
    .locals 1

    iget-boolean v0, p0, Lcom/dchoc/idead/characters/ZombieCharacter;->mFreezed:Z

    return v0
.end method

.method public isKilledOnlyCraftable()Z
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/characters/ZombieCharacter;->mItem:Lcom/dchoc/idead/items/Item;

    check-cast v0, Lcom/dchoc/idead/items/ZombieItem;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/ZombieItem;->isKilledOnlyCraftable()Z

    move-result v0

    return v0
.end method

.method public isPoolable()Z
    .locals 1

    invoke-virtual {p0}, Lcom/dchoc/idead/characters/ZombieCharacter;->isZombieBoss()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isZombieBoss()Z
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/characters/ZombieCharacter;->mItem:Lcom/dchoc/idead/items/Item;

    check-cast v0, Lcom/dchoc/idead/items/ZombieItem;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/ZombieItem;->isZombieBoss()Z

    move-result v0

    return v0
.end method

.method public logicUpdate(I)I
    .locals 1

    invoke-super {p0, p1}, Lcom/dchoc/idead/characters/CharacterObject;->logicUpdate(I)I

    move-result v0

    if-eqz v0, :cond_0

    :goto_0
    return v0

    :cond_0
    iget v0, p0, Lcom/dchoc/idead/characters/ZombieCharacter;->mState:I

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/dchoc/idead/characters/ZombieCharacter;->isAlive()Z

    move-result v0

    if-nez v0, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    invoke-virtual {p0, p1}, Lcom/dchoc/idead/characters/ZombieCharacter;->updateLogic(I)V

    const/4 v0, 0x0

    goto :goto_0
.end method

.method public remove()V
    .locals 1

    invoke-super {p0}, Lcom/dchoc/idead/characters/CharacterObject;->remove()V

    invoke-virtual {p0}, Lcom/dchoc/idead/characters/ZombieCharacter;->resetTargetCrop()V

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/characters/ZombieCharacter;->setAlerted(Z)V

    return-void
.end method

.method protected resetTargetCrop()V
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/characters/ZombieCharacter;->mTargetCrop:Lcom/dchoc/idead/objects/FarmingObject;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/characters/ZombieCharacter;->mTargetCrop:Lcom/dchoc/idead/objects/FarmingObject;

    invoke-virtual {v0}, Lcom/dchoc/idead/objects/FarmingObject;->disableAttack()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/dchoc/idead/characters/ZombieCharacter;->mTargetCrop:Lcom/dchoc/idead/objects/FarmingObject;

    :cond_0
    return-void
.end method

.method public respawn()V
    .locals 1

    const/4 v0, 0x6

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/characters/ZombieCharacter;->changeState(I)V

    return-void
.end method

.method public setAlerted(Z)V
    .locals 1

    if-eqz p1, :cond_0

    iget-boolean v0, p0, Lcom/dchoc/idead/characters/ZombieCharacter;->mAlerted:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/characters/ZombieCharacter;->mScene:Lcom/dchoc/idead/isometric/IsometricScene;

    invoke-virtual {v0, p0}, Lcom/dchoc/idead/isometric/IsometricScene;->addAlertedZombie(Lcom/dchoc/idead/characters/ZombieCharacter;)V

    :goto_0
    invoke-super {p0, p1}, Lcom/dchoc/idead/characters/CharacterObject;->setAlerted(Z)V

    return-void

    :cond_0
    iget-object v0, p0, Lcom/dchoc/idead/characters/ZombieCharacter;->mScene:Lcom/dchoc/idead/isometric/IsometricScene;

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricScene;->setUpdateAlertedObjects()V

    goto :goto_0
.end method

.method public setFollowing(Z)V
    .locals 1

    iput-boolean p1, p0, Lcom/dchoc/idead/characters/ZombieCharacter;->mFollowing:Z

    iget-boolean v0, p0, Lcom/dchoc/idead/characters/ZombieCharacter;->mFollowing:Z

    if-nez v0, :cond_0

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/characters/ZombieCharacter;->changeState(I)V

    :cond_0
    return-void
.end method

.method public setFreezed(Z)V
    .locals 1

    iput-boolean p1, p0, Lcom/dchoc/idead/characters/ZombieCharacter;->mFreezed:Z

    iget-boolean v0, p0, Lcom/dchoc/idead/characters/ZombieCharacter;->mFreezed:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/characters/ZombieCharacter;->changeState(I)V

    :cond_0
    return-void
.end method

.method public setSpawnID(I)V
    .locals 0

    iput p1, p0, Lcom/dchoc/idead/characters/ZombieCharacter;->mSpawnID:I

    return-void
.end method

.method public tryHitPlayer()V
    .locals 1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/dchoc/idead/characters/ZombieCharacter;->mTryHitPlayer:Z

    invoke-virtual {p0}, Lcom/dchoc/idead/characters/ZombieCharacter;->attack()V

    return-void
.end method

.method protected updateLogic(I)V
    .locals 8

    const/4 v7, 0x1

    const/16 v6, 0x2710

    const/16 v5, 0x1388

    const/4 v1, 0x0

    iget v0, p0, Lcom/dchoc/idead/characters/ZombieCharacter;->mState:I

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/dchoc/idead/characters/ZombieCharacter;->mFreezed:Z

    if-eqz v0, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    iget v0, p0, Lcom/dchoc/idead/characters/ZombieCharacter;->mLogicTimer:I

    add-int/2addr v0, p1

    iput v0, p0, Lcom/dchoc/idead/characters/ZombieCharacter;->mLogicTimer:I

    iget-object v0, p0, Lcom/dchoc/idead/characters/ZombieCharacter;->mScene:Lcom/dchoc/idead/isometric/IsometricScene;

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricScene;->getPlayer()Lcom/dchoc/idead/characters/PlayerCharacter;

    move-result-object v2

    invoke-static {p0, v2}, Lcom/dchoc/idead/isometric/IsometricUtils;->calculateDistance(Lcom/dchoc/idead/isometric/IsometricObject;Lcom/dchoc/idead/isometric/IsometricObject;)I

    move-result v3

    iget-object v0, p0, Lcom/dchoc/idead/characters/ZombieCharacter;->mItem:Lcom/dchoc/idead/items/Item;

    check-cast v0, Lcom/dchoc/idead/items/ZombieItem;

    iget v4, p0, Lcom/dchoc/idead/characters/ZombieCharacter;->mLogicTimer:I

    add-int/2addr v4, p1

    iput v4, p0, Lcom/dchoc/idead/characters/ZombieCharacter;->mLogicTimer:I

    invoke-static {}, Lcom/dchoc/idead/tutorial/TutorialFlow;->isCompleted()Z

    move-result v4

    if-nez v4, :cond_2

    iget v0, p0, Lcom/dchoc/idead/characters/ZombieCharacter;->mLogicTimer:I

    iget v2, p0, Lcom/dchoc/idead/characters/ZombieCharacter;->mNextAction:I

    if-le v0, v2, :cond_0

    invoke-virtual {p0}, Lcom/dchoc/idead/characters/ZombieCharacter;->attack()V

    iput v1, p0, Lcom/dchoc/idead/characters/ZombieCharacter;->mLogicTimer:I

    invoke-static {v5, v6}, Lcom/dchoc/toolkit/ToolkitHelpers;->getRandomInt(II)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/characters/ZombieCharacter;->mNextAction:I

    goto :goto_0

    :cond_2
    iget-boolean v4, p0, Lcom/dchoc/idead/characters/ZombieCharacter;->mTryHitPlayer:Z

    if-eqz v4, :cond_5

    invoke-virtual {v0}, Lcom/dchoc/idead/items/ZombieItem;->isZombieBoss()Z

    move-result v4

    if-nez v4, :cond_4

    if-gt v3, v7, :cond_3

    invoke-virtual {v2}, Lcom/dchoc/idead/characters/PlayerCharacter;->hit()V

    :cond_3
    :goto_1
    iput v1, p0, Lcom/dchoc/idead/characters/ZombieCharacter;->mLogicTimer:I

    iput-boolean v1, p0, Lcom/dchoc/idead/characters/ZombieCharacter;->mTryHitPlayer:Z

    goto :goto_0

    :cond_4
    invoke-virtual {v0}, Lcom/dchoc/idead/items/ZombieItem;->isZombieBoss()Z

    move-result v0

    if-eqz v0, :cond_3

    const/4 v0, 0x2

    if-gt v3, v0, :cond_3

    invoke-virtual {v2}, Lcom/dchoc/idead/characters/PlayerCharacter;->hit()V

    goto :goto_1

    :cond_5
    iget-boolean v4, p0, Lcom/dchoc/idead/characters/ZombieCharacter;->mFollowing:Z

    if-eqz v4, :cond_9

    if-le v3, v7, :cond_6

    invoke-virtual {v2}, Lcom/dchoc/idead/characters/PlayerCharacter;->getX()F

    move-result v0

    invoke-virtual {v2}, Lcom/dchoc/idead/characters/PlayerCharacter;->getY()F

    move-result v1

    invoke-virtual {p0, v0, v1}, Lcom/dchoc/idead/characters/ZombieCharacter;->moveTo(FF)Z

    goto :goto_0

    :cond_6
    iget v0, p0, Lcom/dchoc/idead/characters/ZombieCharacter;->mLogicTimer:I

    iget v3, p0, Lcom/dchoc/idead/characters/ZombieCharacter;->mNextAction:I

    if-le v0, v3, :cond_0

    invoke-virtual {v2}, Lcom/dchoc/idead/characters/PlayerCharacter;->getState()I

    move-result v0

    if-eqz v0, :cond_7

    invoke-virtual {v2}, Lcom/dchoc/idead/characters/PlayerCharacter;->getState()I

    move-result v0

    if-ne v0, v7, :cond_8

    :cond_7
    invoke-virtual {v2}, Lcom/dchoc/idead/characters/PlayerCharacter;->getX()F

    move-result v0

    invoke-virtual {v2}, Lcom/dchoc/idead/characters/PlayerCharacter;->getY()F

    move-result v2

    invoke-virtual {p0, v0, v2}, Lcom/dchoc/idead/characters/ZombieCharacter;->turnTo(FF)V

    invoke-virtual {p0}, Lcom/dchoc/idead/characters/ZombieCharacter;->tryHitPlayer()V

    :cond_8
    iput v1, p0, Lcom/dchoc/idead/characters/ZombieCharacter;->mLogicTimer:I

    invoke-static {v5, v6}, Lcom/dchoc/toolkit/ToolkitHelpers;->getRandomInt(II)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/characters/ZombieCharacter;->mNextAction:I

    goto/16 :goto_0

    :cond_9
    invoke-virtual {v0}, Lcom/dchoc/idead/items/ZombieItem;->isZombieBoss()Z

    move-result v0

    if-eqz v0, :cond_a

    iget v0, p0, Lcom/dchoc/idead/characters/ZombieCharacter;->mLogicTimer:I

    iget v3, p0, Lcom/dchoc/idead/characters/ZombieCharacter;->mNextAction:I

    if-le v0, v3, :cond_0

    invoke-virtual {v2}, Lcom/dchoc/idead/characters/PlayerCharacter;->getX()F

    move-result v0

    invoke-virtual {v2}, Lcom/dchoc/idead/characters/PlayerCharacter;->getY()F

    move-result v2

    invoke-virtual {p0, v0, v2}, Lcom/dchoc/idead/characters/ZombieCharacter;->turnTo(FF)V

    invoke-virtual {p0}, Lcom/dchoc/idead/characters/ZombieCharacter;->tryHitPlayer()V

    iput v1, p0, Lcom/dchoc/idead/characters/ZombieCharacter;->mLogicTimer:I

    invoke-static {v5, v6}, Lcom/dchoc/toolkit/ToolkitHelpers;->getRandomInt(II)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/characters/ZombieCharacter;->mNextAction:I

    goto/16 :goto_0

    :cond_a
    iget-object v0, p0, Lcom/dchoc/idead/characters/ZombieCharacter;->mTargetFence:Lcom/dchoc/idead/objects/FenceObject;

    if-eqz v0, :cond_d

    iget v0, p0, Lcom/dchoc/idead/characters/ZombieCharacter;->mLogicTimer:I

    iget v2, p0, Lcom/dchoc/idead/characters/ZombieCharacter;->mNextAction:I

    if-le v0, v2, :cond_b

    invoke-direct {p0}, Lcom/dchoc/idead/characters/ZombieCharacter;->tryAttackFences()Z

    move-result v0

    if-eqz v0, :cond_b

    iput v1, p0, Lcom/dchoc/idead/characters/ZombieCharacter;->mLogicTimer:I

    invoke-static {v5, v6}, Lcom/dchoc/toolkit/ToolkitHelpers;->getRandomInt(II)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/characters/ZombieCharacter;->mNextAction:I

    :cond_b
    :goto_2
    iget v0, p0, Lcom/dchoc/idead/characters/ZombieCharacter;->mLogicTimer:I

    iget v2, p0, Lcom/dchoc/idead/characters/ZombieCharacter;->mNextAction:I

    if-le v0, v2, :cond_0

    invoke-direct {p0}, Lcom/dchoc/idead/characters/ZombieCharacter;->canMove()Z

    move-result v0

    if-eqz v0, :cond_c

    iget-object v3, p0, Lcom/dchoc/idead/characters/ZombieCharacter;->mItem:Lcom/dchoc/idead/items/Item;

    iget-object v0, p0, Lcom/dchoc/idead/characters/ZombieCharacter;->mTile:Lcom/dchoc/idead/isometric/IsometricTile;

    if-eqz v0, :cond_f

    iget-object v0, p0, Lcom/dchoc/idead/characters/ZombieCharacter;->mTile:Lcom/dchoc/idead/isometric/IsometricTile;

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricTile;->getColumn()I

    move-result v0

    :goto_3
    iget-object v2, p0, Lcom/dchoc/idead/characters/ZombieCharacter;->mTile:Lcom/dchoc/idead/isometric/IsometricTile;

    if-eqz v2, :cond_10

    iget-object v2, p0, Lcom/dchoc/idead/characters/ZombieCharacter;->mTile:Lcom/dchoc/idead/isometric/IsometricTile;

    invoke-virtual {v2}, Lcom/dchoc/idead/isometric/IsometricTile;->getRow()I

    move-result v2

    :goto_4
    invoke-static {v3, v0, v2}, Lcom/dchoc/idead/isometric/IsometricUtils;->getNeighborTile(Lcom/dchoc/idead/items/Item;II)Lcom/dchoc/idead/isometric/IsometricTile;

    move-result-object v0

    if-eqz v0, :cond_c

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricTile;->getX()F

    move-result v2

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricTile;->getY()F

    move-result v0

    invoke-virtual {p0, v2, v0}, Lcom/dchoc/idead/characters/ZombieCharacter;->moveTo(FF)Z

    :cond_c
    iput v1, p0, Lcom/dchoc/idead/characters/ZombieCharacter;->mLogicTimer:I

    const/16 v0, 0x7d0

    invoke-static {v0, v5}, Lcom/dchoc/toolkit/ToolkitHelpers;->getRandomInt(II)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/characters/ZombieCharacter;->mNextAction:I

    goto/16 :goto_0

    :cond_d
    iget-object v0, p0, Lcom/dchoc/idead/characters/ZombieCharacter;->mTargetCrop:Lcom/dchoc/idead/objects/FarmingObject;

    if-eqz v0, :cond_b

    iget v0, p0, Lcom/dchoc/idead/characters/ZombieCharacter;->mLogicTimer:I

    iget v2, p0, Lcom/dchoc/idead/characters/ZombieCharacter;->mNextAction:I

    if-le v0, v2, :cond_b

    iget-object v0, p0, Lcom/dchoc/idead/characters/ZombieCharacter;->mTargetCrop:Lcom/dchoc/idead/objects/FarmingObject;

    invoke-virtual {v0}, Lcom/dchoc/idead/objects/FarmingObject;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_e

    invoke-virtual {p0}, Lcom/dchoc/idead/characters/ZombieCharacter;->resetTargetCrop()V

    goto :goto_2

    :cond_e
    iget-object v0, p0, Lcom/dchoc/idead/characters/ZombieCharacter;->mTargetCrop:Lcom/dchoc/idead/objects/FarmingObject;

    invoke-virtual {v0, v7}, Lcom/dchoc/idead/objects/FarmingObject;->fix(Z)V

    invoke-virtual {p0}, Lcom/dchoc/idead/characters/ZombieCharacter;->attack()V

    iput v1, p0, Lcom/dchoc/idead/characters/ZombieCharacter;->mLogicTimer:I

    invoke-static {v5, v6}, Lcom/dchoc/toolkit/ToolkitHelpers;->getRandomInt(II)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/characters/ZombieCharacter;->mNextAction:I

    goto :goto_2

    :cond_f
    move v0, v1

    goto :goto_3

    :cond_10
    move v2, v1

    goto :goto_4
.end method
