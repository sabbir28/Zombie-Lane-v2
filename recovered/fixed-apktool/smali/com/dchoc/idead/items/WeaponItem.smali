.class public Lcom/dchoc/idead/items/WeaponItem;
.super Lcom/dchoc/idead/items/Item;


# static fields
.field public static final ANIMATION_TYPE_CRAFT_SHOOT:I = 0x83f

.field public static final ANIMATION_TYPE_DIG:I = 0x83b

.field public static final ANIMATION_TYPE_MELEE:I = 0x4f

.field public static final ANIMATION_TYPE_PUNCH:I = 0x83d

.field public static final ANIMATION_TYPE_SHOOT:I = 0x836

.field public static final ANIMATION_TYPE_SHOOT_BURST:I = 0x838

.field public static final ANIMATION_TYPE_THROW:I = 0x841

.field public static final DAMAGE_TYPE_ELECTRIC:I = 0x83c

.field public static final DAMAGE_TYPE_FIRE:I = 0x83e

.field public static final DAMAGE_TYPE_FREEZE:I = 0x840

.field public static final DAMAGE_TYPE_NORMAL:I = -0x1

.field public static final SUBTYPE_COUNT:I = 0x8

.field public static final SUBTYPE_CRAFTSHOOT:I = 0x83f

.field public static final SUBTYPE_DIG:I = 0x83b

.field public static final SUBTYPE_GUN:I = 0x835

.field public static final SUBTYPE_GUN_AUTOMATIC:I = 0x837

.field public static final SUBTYPE_INVALID:I = -0x1

.field public static final SUBTYPE_MELEE:I = 0x4f

.field public static final SUBTYPE_MG:I = 0x83a

.field public static final SUBTYPE_PUNCH:I = 0x83d

.field public static final SUBTYPE_THROW:I = 0x841


# instance fields
.field protected mAmmoUsage:I

.field protected mAnimationType:I

.field protected mCrafted:Z

.field protected mDamage:I

.field protected mDamageType:I

.field protected mMaxAmmo:I

.field protected mPaperdollAnimation:[Lcom/dchoc/spriteobject/SpriteObject;

.field protected mPaperdollAnimationID:[I

.field protected mRequiredLevel:I

.field protected mSoundEffectID:I

.field protected mSoundFrame:I

.field protected mSpecialDamages:[[I

.field protected mXpMultiplier:I


# direct methods
.method public constructor <init>(Lcom/dchoc/toolkit/DChocByteArray;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/EOFException;
        }
    .end annotation

    const/4 v1, -0x1

    invoke-direct {p0}, Lcom/dchoc/idead/items/Item;-><init>()V

    const/16 v0, 0x773

    iput v0, p0, Lcom/dchoc/idead/items/WeaponItem;->mType:I

    iput v1, p0, Lcom/dchoc/idead/items/WeaponItem;->mDamageType:I

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/dchoc/idead/items/WeaponItem;->mCrafted:Z

    invoke-virtual {p0, p1}, Lcom/dchoc/idead/items/WeaponItem;->loadData(Lcom/dchoc/toolkit/DChocByteArray;)V

    iget v0, p0, Lcom/dchoc/idead/items/WeaponItem;->mSoundEffectID:I

    if-eq v0, v1, :cond_0

    iget v0, p0, Lcom/dchoc/idead/items/WeaponItem;->mSoundEffectID:I

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->preloadSound(I)V

    :cond_0
    return-void
.end method


# virtual methods
.method public getAmmoUsage()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/items/WeaponItem;->mAmmoUsage:I

    return v0
.end method

.method public getAnimationType()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/items/WeaponItem;->mAnimationType:I

    return v0
.end method

.method public getDamage()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/items/WeaponItem;->mDamage:I

    return v0
.end method

.method public getDamageType()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/items/WeaponItem;->mDamageType:I

    return v0
.end method

.method public getMaxAmmo()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/items/WeaponItem;->mMaxAmmo:I

    return v0
.end method

.method public getPaperdollAnimation()[Lcom/dchoc/spriteobject/SpriteObject;
    .locals 1

    invoke-virtual {p0}, Lcom/dchoc/idead/items/WeaponItem;->loadPaperdollAnimation()V

    iget-object v0, p0, Lcom/dchoc/idead/items/WeaponItem;->mPaperdollAnimation:[Lcom/dchoc/spriteobject/SpriteObject;

    return-object v0
.end method

.method public getRange()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/items/WeaponItem;->mSubType:I

    sparse-switch v0, :sswitch_data_0

    const/4 v0, 0x3

    :goto_0
    return v0

    :sswitch_0
    const/4 v0, 0x1

    goto :goto_0

    nop

    :sswitch_data_0
    .sparse-switch
        0x4f -> :sswitch_0
        0x83b -> :sswitch_0
        0x83d -> :sswitch_0
    .end sparse-switch
.end method

.method public getRequiredLevel()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/items/WeaponItem;->mRequiredLevel:I

    return v0
.end method

.method public getSndEffectID()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/items/WeaponItem;->mSoundEffectID:I

    packed-switch v0, :pswitch_data_0

    :goto_0
    :pswitch_0
    iget v0, p0, Lcom/dchoc/idead/items/WeaponItem;->mSoundEffectID:I

    return v0

    :pswitch_1
    const v0, 0x7f04002a

    iput v0, p0, Lcom/dchoc/idead/items/WeaponItem;->mSoundEffectID:I

    goto :goto_0

    :pswitch_2
    const v0, 0x7f04002c

    iput v0, p0, Lcom/dchoc/idead/items/WeaponItem;->mSoundEffectID:I

    goto :goto_0

    :pswitch_3
    const v0, 0x7f04002d

    iput v0, p0, Lcom/dchoc/idead/items/WeaponItem;->mSoundEffectID:I

    goto :goto_0

    :pswitch_4
    const v0, 0x7f04002e

    iput v0, p0, Lcom/dchoc/idead/items/WeaponItem;->mSoundEffectID:I

    goto :goto_0

    :pswitch_5
    const v0, 0x7f04002f

    iput v0, p0, Lcom/dchoc/idead/items/WeaponItem;->mSoundEffectID:I

    goto :goto_0

    :pswitch_6
    const/high16 v0, 0x7f040000

    iput v0, p0, Lcom/dchoc/idead/items/WeaponItem;->mSoundEffectID:I

    goto :goto_0

    :pswitch_7
    const v0, 0x7f040001

    iput v0, p0, Lcom/dchoc/idead/items/WeaponItem;->mSoundEffectID:I

    goto :goto_0

    :pswitch_8
    const v0, 0x7f040002

    iput v0, p0, Lcom/dchoc/idead/items/WeaponItem;->mSoundEffectID:I

    goto :goto_0

    :pswitch_9
    const v0, 0x7f040003

    iput v0, p0, Lcom/dchoc/idead/items/WeaponItem;->mSoundEffectID:I

    goto :goto_0

    :pswitch_a
    const v0, 0x7f040007

    iput v0, p0, Lcom/dchoc/idead/items/WeaponItem;->mSoundEffectID:I

    goto :goto_0

    :pswitch_b
    const v0, 0x7f040008

    iput v0, p0, Lcom/dchoc/idead/items/WeaponItem;->mSoundEffectID:I

    goto :goto_0

    :pswitch_c
    const v0, 0x7f040009

    iput v0, p0, Lcom/dchoc/idead/items/WeaponItem;->mSoundEffectID:I

    goto :goto_0

    nop

    :pswitch_data_0
    .packed-switch 0x5
        :pswitch_1
        :pswitch_2
        :pswitch_3
        :pswitch_4
        :pswitch_5
        :pswitch_6
        :pswitch_7
        :pswitch_8
        :pswitch_9
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_a
        :pswitch_b
        :pswitch_c
    .end packed-switch
.end method

.method public getSndFrame()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/items/WeaponItem;->mSoundFrame:I

    return v0
.end method

.method public getSpecialDamages()[[I
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/items/WeaponItem;->mSpecialDamages:[[I

    return-object v0
.end method

.method public getXpMultiplier()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/items/WeaponItem;->mXpMultiplier:I

    return v0
.end method

.method public hasSpecialDamages()Z
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/items/WeaponItem;->mSpecialDamages:[[I

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isCrafted()Z
    .locals 1

    iget-boolean v0, p0, Lcom/dchoc/idead/items/WeaponItem;->mCrafted:Z

    return v0
.end method

.method public isLockedByLevel()Z
    .locals 2

    iget v0, p0, Lcom/dchoc/idead/items/WeaponItem;->mRequiredLevel:I

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v1

    if-le v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method protected loadData(Lcom/dchoc/toolkit/DChocByteArray;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/EOFException;
        }
    .end annotation

    const/4 v2, 0x1

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/items/WeaponItem;->mID:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/items/WeaponItem;->mTitle:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/items/WeaponItem;->mDescription:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/items/WeaponItem;->mDamage:I

    invoke-static {p1}, Lcom/dchoc/toolkit/ToolkitHelpers;->readValueList(Lcom/dchoc/toolkit/DChocByteArray;)[[I

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/idead/items/WeaponItem;->mSpecialDamages:[[I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/items/WeaponItem;->mSoundFrame:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/items/WeaponItem;->mSoundEffectID:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/items/WeaponItem;->mSubType:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/items/WeaponItem;->mAnimationType:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readBoolean()Z

    move-result v0

    iput-boolean v0, p0, Lcom/dchoc/idead/items/WeaponItem;->mCrafted:Z

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/items/WeaponItem;->mMaxAmmo:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/items/WeaponItem;->mAmmoUsage:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/items/WeaponItem;->mRequiredLevel:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/items/WeaponItem;->mPrice:I

    iget v0, p0, Lcom/dchoc/idead/items/WeaponItem;->mID:I

    const/16 v1, 0xacb

    if-ne v0, v1, :cond_0

    const/16 v0, 0x11

    iput v0, p0, Lcom/dchoc/idead/items/WeaponItem;->mPrice:I

    :cond_0
    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/items/WeaponItem;->mCurrency:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readBoolean()Z

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/items/WeaponItem;->mIconAnimationID:I

    invoke-static {p1, v2}, Lcom/dchoc/toolkit/ToolkitHelpers;->readResourceIDs(Lcom/dchoc/toolkit/DChocByteArray;Z)[I

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/idead/items/WeaponItem;->mAnimationIDs:[I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/items/WeaponItem;->mXpMultiplier:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    invoke-static {p1, v2}, Lcom/dchoc/toolkit/ToolkitHelpers;->readResourceIDs(Lcom/dchoc/toolkit/DChocByteArray;Z)[I

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/idead/items/WeaponItem;->mPaperdollAnimationID:[I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/items/WeaponItem;->mDamageType:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readBoolean()Z

    move-result v0

    iput-boolean v0, p0, Lcom/dchoc/idead/items/WeaponItem;->mShopItem:Z

    return-void
.end method

.method public loadPaperdollAnimation()V
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/items/WeaponItem;->mPaperdollAnimation:[Lcom/dchoc/spriteobject/SpriteObject;

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/items/WeaponItem;->mPaperdollAnimationID:[I

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->load([I)[Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/idead/items/WeaponItem;->mPaperdollAnimation:[Lcom/dchoc/spriteobject/SpriteObject;

    :cond_0
    return-void
.end method

.method public playDyingSound()V
    .locals 2

    const/4 v1, -0x1

    iget v0, p0, Lcom/dchoc/idead/items/WeaponItem;->mDamageType:I

    packed-switch v0, :pswitch_data_0

    :pswitch_0
    move v0, v1

    :goto_0
    if-eq v0, v1, :cond_0

    invoke-static {v0}, Lcom/dchoc/iphonewrappers/iWrapper;->playSoundFx(I)V

    :cond_0
    return-void

    :pswitch_1
    const v0, 0x7f040007

    goto :goto_0

    :pswitch_2
    const v0, 0x7f040008

    goto :goto_0

    :pswitch_3
    const v0, 0x7f040009

    goto :goto_0

    nop

    :pswitch_data_0
    .packed-switch 0x83c
        :pswitch_1
        :pswitch_0
        :pswitch_2
        :pswitch_0
        :pswitch_3
    .end packed-switch
.end method

.method public playFrameSound(I)V
    .locals 1

    invoke-virtual {p0}, Lcom/dchoc/idead/items/WeaponItem;->getSndFrame()I

    move-result v0

    if-ne p1, v0, :cond_0

    invoke-virtual {p0}, Lcom/dchoc/idead/items/WeaponItem;->getSndEffectID()I

    move-result v0

    invoke-static {v0}, Lcom/dchoc/iphonewrappers/iWrapper;->playSoundFx(I)V

    :cond_0
    return-void
.end method

.method public playWeaponSound()V
    .locals 1

    invoke-virtual {p0}, Lcom/dchoc/idead/items/WeaponItem;->getSndEffectID()I

    move-result v0

    invoke-static {v0}, Lcom/dchoc/iphonewrappers/iWrapper;->playSoundFx(I)V

    return-void
.end method
