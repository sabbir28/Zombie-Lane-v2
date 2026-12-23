.class public Lcom/dchoc/idead/characters/PlayerCharacter;
.super Lcom/dchoc/idead/characters/CharacterObject;


# static fields
.field public static final ANIMATIONS_COUNT:I = 0xb

.field public static final ANIMATION_DIG:I = 0x2

.field public static final ANIMATION_HIT:I = 0x7

.field public static final ANIMATION_IDLE:I = 0x0

.field public static final ANIMATION_MELEE:I = 0x3

.field public static final ANIMATION_PUNCH:I = 0x6

.field public static final ANIMATION_REPAIR:I = 0x8

.field public static final ANIMATION_SHOOT:I = 0x4

.field public static final ANIMATION_SHOOT_BURST:I = 0xa

.field public static final ANIMATION_SHOOT_CRAFTABLE:I = 0x9

.field public static final ANIMATION_THROW:I = 0x5

.field public static final ANIMATION_WALK:I = 0x1

.field public static final DIZZY_TIME:I = 0x7d0

.field public static final INITIAL_ACTION_POOL_CAPACITY:I = 0x5

.field public static smActionsPool:Ljava/util/Vector;

.field private static smAnimationLoaded:Z

.field private static smArrowAnimation:Lcom/dchoc/spriteobject/SpriteObject;

.field private static smOuchAnimation:Lcom/dchoc/spriteobject/SpriteObject;

.field private static smStarsAnimation:Lcom/dchoc/spriteobject/SpriteObject;


# instance fields
.field private mActions:Ljava/util/Vector;

.field private mAttackWeapon:Lcom/dchoc/idead/items/WeaponItem;

.field private mAvatar:Lcom/dchoc/idead/player/AvatarDescription;

.field private mCurrentAction:Lcom/dchoc/idead/actions/Action;

.field private mDizzy:Z

.field private mDizzyTimer:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x0

    sput-boolean v0, Lcom/dchoc/idead/characters/PlayerCharacter;->smAnimationLoaded:Z

    return-void
.end method

.method public constructor <init>(Lcom/dchoc/idead/isometric/IsometricScene;)V
    .locals 3

    const/4 v1, 0x5

    const/4 v2, 0x1

    invoke-direct {p0, p1, v2}, Lcom/dchoc/idead/characters/CharacterObject;-><init>(Lcom/dchoc/idead/isometric/IsometricScene;I)V

    sget-object v0, Lcom/dchoc/idead/characters/PlayerCharacter;->smActionsPool:Ljava/util/Vector;

    if-nez v0, :cond_0

    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0, v1}, Ljava/util/Vector;-><init>(I)V

    sput-object v0, Lcom/dchoc/idead/characters/PlayerCharacter;->smActionsPool:Ljava/util/Vector;

    :cond_0
    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0, v1}, Ljava/util/Vector;-><init>(I)V

    iput-object v0, p0, Lcom/dchoc/idead/characters/PlayerCharacter;->mActions:Ljava/util/Vector;

    sget-boolean v0, Lcom/dchoc/idead/characters/PlayerCharacter;->smAnimationLoaded:Z

    if-nez v0, :cond_1

    const v0, 0x10556

    iget v1, p0, Lcom/dchoc/idead/characters/PlayerCharacter;->mGfxProfile:I

    invoke-static {v0, v1}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(II)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    sput-object v0, Lcom/dchoc/idead/characters/PlayerCharacter;->smArrowAnimation:Lcom/dchoc/spriteobject/SpriteObject;

    const v0, 0x10550

    iget v1, p0, Lcom/dchoc/idead/characters/PlayerCharacter;->mGfxProfile:I

    invoke-static {v0, v1}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(II)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    sput-object v0, Lcom/dchoc/idead/characters/PlayerCharacter;->smOuchAnimation:Lcom/dchoc/spriteobject/SpriteObject;

    const v0, 0x10559

    iget v1, p0, Lcom/dchoc/idead/characters/PlayerCharacter;->mGfxProfile:I

    invoke-static {v0, v1}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(II)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    sput-object v0, Lcom/dchoc/idead/characters/PlayerCharacter;->smStarsAnimation:Lcom/dchoc/spriteobject/SpriteObject;

    sput-boolean v2, Lcom/dchoc/idead/characters/PlayerCharacter;->smAnimationLoaded:Z

    :cond_1
    return-void
.end method

.method private createAction(I)Lcom/dchoc/idead/actions/Action;
    .locals 3

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    sget-object v0, Lcom/dchoc/idead/characters/PlayerCharacter;->smActionsPool:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_1

    sget-object v0, Lcom/dchoc/idead/characters/PlayerCharacter;->smActionsPool:Ljava/util/Vector;

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/actions/Action;

    invoke-virtual {v0}, Lcom/dchoc/idead/actions/Action;->getType()I

    move-result v2

    if-ne v2, p1, :cond_0

    sget-object v2, Lcom/dchoc/idead/characters/PlayerCharacter;->smActionsPool:Ljava/util/Vector;

    invoke-static {v1, v2}, Lcom/dchoc/toolkit/ToolkitHelpers;->fastRemove(ILjava/util/Vector;)V

    :goto_1
    return-object v0

    :cond_0
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0

    :cond_1
    const/4 v0, 0x1

    if-ne p1, v0, :cond_2

    new-instance v0, Lcom/dchoc/idead/actions/MoveAction;

    invoke-direct {v0}, Lcom/dchoc/idead/actions/MoveAction;-><init>()V

    goto :goto_1

    :cond_2
    const/4 v0, 0x2

    if-ne p1, v0, :cond_3

    new-instance v0, Lcom/dchoc/idead/actions/AttackAction;

    invoke-direct {v0}, Lcom/dchoc/idead/actions/AttackAction;-><init>()V

    goto :goto_1

    :cond_3
    const/4 v0, 0x3

    if-ne p1, v0, :cond_4

    new-instance v0, Lcom/dchoc/idead/actions/ConstructAction;

    invoke-direct {v0}, Lcom/dchoc/idead/actions/ConstructAction;-><init>()V

    goto :goto_1

    :cond_4
    const/4 v0, 0x4

    if-ne p1, v0, :cond_5

    new-instance v0, Lcom/dchoc/idead/actions/LootAction;

    invoke-direct {v0}, Lcom/dchoc/idead/actions/LootAction;-><init>()V

    goto :goto_1

    :cond_5
    const/4 v0, 0x5

    if-ne p1, v0, :cond_6

    new-instance v0, Lcom/dchoc/idead/actions/FarmingAction;

    invoke-direct {v0}, Lcom/dchoc/idead/actions/FarmingAction;-><init>()V

    goto :goto_1

    :cond_6
    const/4 v0, 0x0

    goto :goto_1
.end method

.method public static isAttackAnimation(I)Z
    .locals 1

    packed-switch p0, :pswitch_data_0

    :pswitch_0
    const/4 v0, 0x0

    :goto_0
    return v0

    :pswitch_1
    const/4 v0, 0x1

    goto :goto_0

    nop

    :pswitch_data_0
    .packed-switch 0x2
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_0
        :pswitch_0
        :pswitch_1
        :pswitch_1
    .end packed-switch
.end method

.method private poolAction(Lcom/dchoc/idead/actions/Action;)V
    .locals 1

    sget-object v0, Lcom/dchoc/idead/characters/PlayerCharacter;->smActionsPool:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    return-void
.end method

.method private updateTooltipAtActionStart()V
    .locals 2

    iget-object v0, p0, Lcom/dchoc/idead/characters/PlayerCharacter;->mCurrentAction:Lcom/dchoc/idead/actions/Action;

    invoke-virtual {v0}, Lcom/dchoc/idead/actions/Action;->getType()I

    move-result v0

    const/4 v1, 0x5

    if-eq v0, v1, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/characters/PlayerCharacter;->mCurrentAction:Lcom/dchoc/idead/actions/Action;

    invoke-virtual {v0}, Lcom/dchoc/idead/actions/Action;->getType()I

    move-result v0

    const/4 v1, 0x3

    if-eq v0, v1, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/characters/PlayerCharacter;->mCurrentAction:Lcom/dchoc/idead/actions/Action;

    invoke-virtual {v0}, Lcom/dchoc/idead/actions/Action;->getType()I

    move-result v0

    const/4 v1, 0x4

    if-ne v0, v1, :cond_1

    :cond_0
    iget-object v0, p0, Lcom/dchoc/idead/characters/PlayerCharacter;->mCurrentAction:Lcom/dchoc/idead/actions/Action;

    invoke-virtual {v0}, Lcom/dchoc/idead/actions/Action;->getTarget()Lcom/dchoc/idead/isometric/IsometricObject;

    move-result-object v0

    invoke-static {v0}, Lcom/dchoc/hud/HUD;->updateHealthBarAtActionStart(Lcom/dchoc/idead/isometric/IsometricObject;)V

    :cond_1
    return-void
.end method


# virtual methods
.method public addAction(ILcom/dchoc/idead/isometric/IsometricObject;)Lcom/dchoc/idead/actions/Action;
    .locals 4

    const/4 v1, 0x0

    iget-object v0, p0, Lcom/dchoc/idead/characters/PlayerCharacter;->mActions:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    const/4 v2, 0x5

    if-lt v0, v2, :cond_0

    move-object v0, v1

    :goto_0
    return-object v0

    :cond_0
    invoke-virtual {p0}, Lcom/dchoc/idead/characters/PlayerCharacter;->getLastAction()Lcom/dchoc/idead/actions/Action;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/dchoc/idead/actions/Action;->getType()I

    move-result v2

    const/4 v3, 0x1

    if-eq v2, v3, :cond_1

    invoke-virtual {v0}, Lcom/dchoc/idead/actions/Action;->getType()I

    move-result v2

    if-ne v2, p1, :cond_1

    invoke-virtual {v0}, Lcom/dchoc/idead/actions/Action;->getTarget()Lcom/dchoc/idead/isometric/IsometricObject;

    move-result-object v2

    if-ne v2, p2, :cond_1

    invoke-virtual {v0}, Lcom/dchoc/idead/actions/Action;->getClickCount()I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {v0, v1}, Lcom/dchoc/idead/actions/Action;->setClickCount(I)V

    goto :goto_0

    :cond_1
    invoke-direct {p0, p1}, Lcom/dchoc/idead/characters/PlayerCharacter;->createAction(I)Lcom/dchoc/idead/actions/Action;

    move-result-object v0

    if-nez v0, :cond_2

    move-object v0, v1

    goto :goto_0

    :cond_2
    invoke-virtual {v0, p0, p2}, Lcom/dchoc/idead/actions/Action;->init(Lcom/dchoc/idead/characters/PlayerCharacter;Lcom/dchoc/idead/isometric/IsometricObject;)V

    invoke-virtual {v0}, Lcom/dchoc/idead/actions/Action;->prepare()V

    iget-object v1, p0, Lcom/dchoc/idead/characters/PlayerCharacter;->mActions:Ljava/util/Vector;

    invoke-virtual {v1, v0}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    goto :goto_0
.end method

.method protected addFloater(Ljava/lang/String;)V
    .locals 3

    iget-object v0, p0, Lcom/dchoc/idead/characters/PlayerCharacter;->mScene:Lcom/dchoc/idead/isometric/IsometricScene;

    iget-object v1, p0, Lcom/dchoc/idead/characters/PlayerCharacter;->mToScreen:Lcom/dchoc/math/Vec2;

    invoke-virtual {v1}, Lcom/dchoc/math/Vec2;->getX()F

    move-result v1

    iget-object v2, p0, Lcom/dchoc/idead/characters/PlayerCharacter;->mToScreen:Lcom/dchoc/math/Vec2;

    invoke-virtual {v2}, Lcom/dchoc/math/Vec2;->getY()F

    move-result v2

    invoke-virtual {v0, p1, v1, v2}, Lcom/dchoc/idead/isometric/IsometricScene;->addFloater(Ljava/lang/String;FF)V

    return-void
.end method

.method public addMoveAction(FF)Z
    .locals 5

    const/4 v4, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x1

    iget-object v0, p0, Lcom/dchoc/idead/characters/PlayerCharacter;->mActions:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    const/4 v3, 0x5

    if-lt v0, v3, :cond_0

    move v0, v1

    :goto_0
    return v0

    :cond_0
    invoke-virtual {p0}, Lcom/dchoc/idead/characters/PlayerCharacter;->getLastAction()Lcom/dchoc/idead/actions/Action;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lcom/dchoc/idead/actions/Action;->getType()I

    move-result v3

    if-ne v3, v2, :cond_2

    iget-object v3, p0, Lcom/dchoc/idead/characters/PlayerCharacter;->mCurrentAction:Lcom/dchoc/idead/actions/Action;

    if-eq v0, v3, :cond_1

    check-cast v0, Lcom/dchoc/idead/actions/MoveAction;

    invoke-virtual {v0, p1, p2}, Lcom/dchoc/idead/actions/MoveAction;->setTarget(FF)V

    move v0, v2

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/dchoc/idead/characters/PlayerCharacter;->mCurrentAction:Lcom/dchoc/idead/actions/Action;

    invoke-virtual {v0}, Lcom/dchoc/idead/actions/Action;->cancel()V

    iget-object v0, p0, Lcom/dchoc/idead/characters/PlayerCharacter;->mCurrentAction:Lcom/dchoc/idead/actions/Action;

    invoke-direct {p0, v0}, Lcom/dchoc/idead/characters/PlayerCharacter;->poolAction(Lcom/dchoc/idead/actions/Action;)V

    iput-object v4, p0, Lcom/dchoc/idead/characters/PlayerCharacter;->mCurrentAction:Lcom/dchoc/idead/actions/Action;

    :cond_2
    invoke-direct {p0, v2}, Lcom/dchoc/idead/characters/PlayerCharacter;->createAction(I)Lcom/dchoc/idead/actions/Action;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/actions/MoveAction;

    if-nez v0, :cond_3

    move v0, v1

    goto :goto_0

    :cond_3
    invoke-virtual {v0, p0, v4}, Lcom/dchoc/idead/actions/MoveAction;->init(Lcom/dchoc/idead/characters/PlayerCharacter;Lcom/dchoc/idead/isometric/IsometricObject;)V

    invoke-virtual {v0, p1, p2}, Lcom/dchoc/idead/actions/MoveAction;->setTarget(FF)V

    invoke-virtual {v0}, Lcom/dchoc/idead/actions/MoveAction;->prepare()V

    iget-object v1, p0, Lcom/dchoc/idead/characters/PlayerCharacter;->mActions:Ljava/util/Vector;

    invoke-virtual {v1, v0}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    move v0, v2

    goto :goto_0
.end method

.method public attack(Lcom/dchoc/idead/items/WeaponItem;)V
    .locals 1

    iput-object p1, p0, Lcom/dchoc/idead/characters/PlayerCharacter;->mAttackWeapon:Lcom/dchoc/idead/items/WeaponItem;

    if-nez p1, :cond_0

    :goto_0
    return-void

    :cond_0
    invoke-virtual {p1}, Lcom/dchoc/idead/items/WeaponItem;->getAnimationType()I

    move-result v0

    sparse-switch v0, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/characters/PlayerCharacter;->changeState(I)V

    goto :goto_0

    :sswitch_1
    const/16 v0, 0xd

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/characters/PlayerCharacter;->changeState(I)V

    goto :goto_0

    :sswitch_2
    const/4 v0, 0x3

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/characters/PlayerCharacter;->changeState(I)V

    goto :goto_0

    :sswitch_3
    const/16 v0, 0xc

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/characters/PlayerCharacter;->changeState(I)V

    goto :goto_0

    :sswitch_4
    const/16 v0, 0xb

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/characters/PlayerCharacter;->changeState(I)V

    goto :goto_0

    :sswitch_5
    const/16 v0, 0xa

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/characters/PlayerCharacter;->changeState(I)V

    goto :goto_0

    :sswitch_6
    const/16 v0, 0x9

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/characters/PlayerCharacter;->changeState(I)V

    goto :goto_0

    nop

    :sswitch_data_0
    .sparse-switch
        0x4f -> :sswitch_0
        0x836 -> :sswitch_2
        0x838 -> :sswitch_3
        0x83b -> :sswitch_1
        0x83d -> :sswitch_5
        0x83f -> :sswitch_4
        0x841 -> :sswitch_6
    .end sparse-switch
.end method

.method public cancelActions(Z)V
    .locals 3

    const/4 v2, 0x0

    if-eqz p1, :cond_1

    iget-object v0, p0, Lcom/dchoc/idead/characters/PlayerCharacter;->mCurrentAction:Lcom/dchoc/idead/actions/Action;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/dchoc/idead/characters/PlayerCharacter;->mCurrentAction:Lcom/dchoc/idead/actions/Action;

    invoke-virtual {v0, v2}, Lcom/dchoc/idead/actions/Action;->setClickCount(I)V

    iget-object v0, p0, Lcom/dchoc/idead/characters/PlayerCharacter;->mCurrentAction:Lcom/dchoc/idead/actions/Action;

    invoke-virtual {v0}, Lcom/dchoc/idead/actions/Action;->isStarted()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/characters/PlayerCharacter;->mCurrentAction:Lcom/dchoc/idead/actions/Action;

    invoke-virtual {v0}, Lcom/dchoc/idead/actions/Action;->isCancelable()Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    iget-object v0, p0, Lcom/dchoc/idead/characters/PlayerCharacter;->mCurrentAction:Lcom/dchoc/idead/actions/Action;

    invoke-virtual {v0}, Lcom/dchoc/idead/actions/Action;->cancel()V

    iget-object v0, p0, Lcom/dchoc/idead/characters/PlayerCharacter;->mCurrentAction:Lcom/dchoc/idead/actions/Action;

    invoke-direct {p0, v0}, Lcom/dchoc/idead/characters/PlayerCharacter;->poolAction(Lcom/dchoc/idead/actions/Action;)V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/dchoc/idead/characters/PlayerCharacter;->mCurrentAction:Lcom/dchoc/idead/actions/Action;

    :cond_1
    move v1, v2

    :goto_0
    iget-object v0, p0, Lcom/dchoc/idead/characters/PlayerCharacter;->mActions:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_2

    iget-object v0, p0, Lcom/dchoc/idead/characters/PlayerCharacter;->mActions:Ljava/util/Vector;

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/actions/Action;

    invoke-virtual {v0}, Lcom/dchoc/idead/actions/Action;->cancel()V

    invoke-direct {p0, v0}, Lcom/dchoc/idead/characters/PlayerCharacter;->poolAction(Lcom/dchoc/idead/actions/Action;)V

    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0

    :cond_2
    iget-object v0, p0, Lcom/dchoc/idead/characters/PlayerCharacter;->mActions:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->removeAllElements()V

    invoke-static {v2, v2}, Lcom/dchoc/hud/HUD;->closeHealthBars(ZZ)V

    return-void
.end method

.method public cancelCurrentAction(Z)V
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/characters/PlayerCharacter;->mCurrentAction:Lcom/dchoc/idead/actions/Action;

    if-eqz v0, :cond_1

    if-nez p1, :cond_0

    if-nez p1, :cond_1

    iget-object v0, p0, Lcom/dchoc/idead/characters/PlayerCharacter;->mCurrentAction:Lcom/dchoc/idead/actions/Action;

    invoke-virtual {v0}, Lcom/dchoc/idead/actions/Action;->isCancelable()Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    iget-object v0, p0, Lcom/dchoc/idead/characters/PlayerCharacter;->mCurrentAction:Lcom/dchoc/idead/actions/Action;

    invoke-virtual {v0}, Lcom/dchoc/idead/actions/Action;->cancel()V

    iget-object v0, p0, Lcom/dchoc/idead/characters/PlayerCharacter;->mCurrentAction:Lcom/dchoc/idead/actions/Action;

    invoke-direct {p0, v0}, Lcom/dchoc/idead/characters/PlayerCharacter;->poolAction(Lcom/dchoc/idead/actions/Action;)V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/dchoc/idead/characters/PlayerCharacter;->mCurrentAction:Lcom/dchoc/idead/actions/Action;

    :cond_1
    return-void
.end method

.method protected changeState(I)V
    .locals 4

    const/4 v3, 0x2

    const/4 v1, 0x1

    const/4 v2, 0x0

    iget v0, p0, Lcom/dchoc/idead/characters/PlayerCharacter;->mState:I

    if-ne v0, v1, :cond_0

    if-eq p1, v1, :cond_0

    invoke-virtual {p0}, Lcom/dchoc/idead/characters/PlayerCharacter;->resetSpeed()V

    :cond_0
    packed-switch p1, :pswitch_data_0

    :goto_0
    :pswitch_0
    iput p1, p0, Lcom/dchoc/idead/characters/PlayerCharacter;->mState:I

    return-void

    :pswitch_1
    iget-object v0, p0, Lcom/dchoc/idead/characters/PlayerCharacter;->mAnimations:Lcom/dchoc/idead/animation/Animations;

    invoke-virtual {v0, v2, v1}, Lcom/dchoc/idead/animation/Animations;->changeAnimation(IZ)V

    goto :goto_0

    :pswitch_2
    iget-object v0, p0, Lcom/dchoc/idead/characters/PlayerCharacter;->mAnimations:Lcom/dchoc/idead/animation/Animations;

    invoke-virtual {v0, v1, v1}, Lcom/dchoc/idead/animation/Animations;->changeAnimation(IZ)V

    goto :goto_0

    :pswitch_3
    iget-object v0, p0, Lcom/dchoc/idead/characters/PlayerCharacter;->mAnimations:Lcom/dchoc/idead/animation/Animations;

    const/4 v1, 0x3

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/idead/animation/Animations;->changeAnimation(IZ)V

    goto :goto_0

    :pswitch_4
    iget-object v0, p0, Lcom/dchoc/idead/characters/PlayerCharacter;->mAnimations:Lcom/dchoc/idead/animation/Animations;

    const/4 v1, 0x4

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/idead/animation/Animations;->changeAnimation(IZ)V

    goto :goto_0

    :pswitch_5
    iget-object v0, p0, Lcom/dchoc/idead/characters/PlayerCharacter;->mAnimations:Lcom/dchoc/idead/animation/Animations;

    const/16 v1, 0x9

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/idead/animation/Animations;->changeAnimation(IZ)V

    goto :goto_0

    :pswitch_6
    iget-object v0, p0, Lcom/dchoc/idead/characters/PlayerCharacter;->mAnimations:Lcom/dchoc/idead/animation/Animations;

    invoke-virtual {v0, v3, v2}, Lcom/dchoc/idead/animation/Animations;->changeAnimation(IZ)V

    goto :goto_0

    :pswitch_7
    iget-object v0, p0, Lcom/dchoc/idead/characters/PlayerCharacter;->mAnimations:Lcom/dchoc/idead/animation/Animations;

    const/16 v1, 0xa

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/idead/animation/Animations;->changeAnimation(IZ)V

    goto :goto_0

    :pswitch_8
    iget-object v0, p0, Lcom/dchoc/idead/characters/PlayerCharacter;->mAnimations:Lcom/dchoc/idead/animation/Animations;

    const/4 v1, 0x5

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/idead/animation/Animations;->changeAnimation(IZ)V

    goto :goto_0

    :pswitch_9
    iget-object v0, p0, Lcom/dchoc/idead/characters/PlayerCharacter;->mAnimations:Lcom/dchoc/idead/animation/Animations;

    const/4 v1, 0x6

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/idead/animation/Animations;->changeAnimation(IZ)V

    goto :goto_0

    :pswitch_a
    iget-object v0, p0, Lcom/dchoc/idead/characters/PlayerCharacter;->mAnimations:Lcom/dchoc/idead/animation/Animations;

    const/4 v1, 0x7

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/idead/animation/Animations;->changeAnimation(IZ)V

    goto :goto_0

    :pswitch_b
    iget-object v0, p0, Lcom/dchoc/idead/characters/PlayerCharacter;->mAnimations:Lcom/dchoc/idead/animation/Animations;

    invoke-virtual {v0, v3, v2}, Lcom/dchoc/idead/animation/Animations;->changeAnimation(IZ)V

    goto :goto_0

    :pswitch_c
    invoke-virtual {p0}, Lcom/dchoc/idead/characters/PlayerCharacter;->getAvatar()Lcom/dchoc/idead/player/AvatarDescription;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/player/AvatarDescription;->getGender()I

    move-result v0

    const/16 v1, 0x2b

    if-ne v0, v1, :cond_1

    iget-object v0, p0, Lcom/dchoc/idead/characters/PlayerCharacter;->mAnimations:Lcom/dchoc/idead/animation/Animations;

    invoke-virtual {v0, v3, v2}, Lcom/dchoc/idead/animation/Animations;->changeAnimation(IZ)V

    :goto_1
    const v0, 0x7f040028

    invoke-static {v0}, Lcom/dchoc/iphonewrappers/iWrapper;->playSoundFx(I)V

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/dchoc/idead/characters/PlayerCharacter;->mAnimations:Lcom/dchoc/idead/animation/Animations;

    const/16 v1, 0x8

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/idead/animation/Animations;->changeAnimation(IZ)V

    goto :goto_1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_2
        :pswitch_3
        :pswitch_4
        :pswitch_a
        :pswitch_b
        :pswitch_0
        :pswitch_c
        :pswitch_0
        :pswitch_8
        :pswitch_9
        :pswitch_5
        :pswitch_7
        :pswitch_6
    .end packed-switch
.end method

.method public dig()V
    .locals 1

    const/4 v0, 0x5

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/characters/PlayerCharacter;->changeState(I)V

    return-void
.end method

.method public doDraw(Lcom/dchoc/idead/isometric/Camera;)V
    .locals 4

    invoke-super {p0, p1}, Lcom/dchoc/idead/characters/CharacterObject;->doDraw(Lcom/dchoc/idead/isometric/Camera;)V

    iget-object v0, p0, Lcom/dchoc/idead/characters/PlayerCharacter;->mToScreen:Lcom/dchoc/math/Vec2;

    invoke-virtual {v0}, Lcom/dchoc/math/Vec2;->getX()F

    move-result v0

    invoke-virtual {p1}, Lcom/dchoc/idead/isometric/Camera;->getX()F

    move-result v1

    sub-float/2addr v0, v1

    iget-object v1, p0, Lcom/dchoc/idead/characters/PlayerCharacter;->mToScreen:Lcom/dchoc/math/Vec2;

    invoke-virtual {v1}, Lcom/dchoc/math/Vec2;->getY()F

    move-result v1

    invoke-virtual {p1}, Lcom/dchoc/idead/isometric/Camera;->getY()F

    move-result v2

    sub-float/2addr v1, v2

    iget v2, p0, Lcom/dchoc/idead/characters/PlayerCharacter;->mState:I

    const/4 v3, 0x4

    if-ne v2, v3, :cond_1

    sget-object v2, Lcom/dchoc/idead/characters/PlayerCharacter;->smOuchAnimation:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-static {}, Lcom/dchoc/idead/animation/AnimationsManager;->getTimer()I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/dchoc/spriteobject/SpriteObject;->setElapsedTime(I)V

    sget-object v2, Lcom/dchoc/idead/characters/PlayerCharacter;->smOuchAnimation:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v2, v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;->draw(FF)V

    :cond_0
    :goto_0
    return-void

    :cond_1
    iget-boolean v2, p0, Lcom/dchoc/idead/characters/PlayerCharacter;->mDizzy:Z

    if-eqz v2, :cond_2

    sget-object v2, Lcom/dchoc/idead/characters/PlayerCharacter;->smStarsAnimation:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-static {}, Lcom/dchoc/idead/animation/AnimationsManager;->getTimer()I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/dchoc/spriteobject/SpriteObject;->setElapsedTime(I)V

    sget-object v2, Lcom/dchoc/idead/characters/PlayerCharacter;->smStarsAnimation:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v2, v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;->draw(FF)V

    goto :goto_0

    :cond_2
    iget-object v2, p0, Lcom/dchoc/idead/characters/PlayerCharacter;->mScene:Lcom/dchoc/idead/isometric/IsometricScene;

    invoke-virtual {v2}, Lcom/dchoc/idead/isometric/IsometricScene;->getPlayer()Lcom/dchoc/idead/characters/PlayerCharacter;

    move-result-object v2

    if-ne v2, p0, :cond_0

    sget-object v2, Lcom/dchoc/idead/characters/PlayerCharacter;->smArrowAnimation:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-static {}, Lcom/dchoc/idead/animation/AnimationsManager;->getTimer()I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/dchoc/spriteobject/SpriteObject;->setElapsedTime(I)V

    sget-object v2, Lcom/dchoc/idead/characters/PlayerCharacter;->smArrowAnimation:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v2, v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;->draw(FF)V

    goto :goto_0
.end method

.method public eventRecieved(I)V
    .locals 12

    const/4 v11, 0x3

    const/4 v2, 0x0

    const/4 v4, -0x3

    invoke-super {p0, p1}, Lcom/dchoc/idead/characters/CharacterObject;->eventRecieved(I)V

    packed-switch p1, :pswitch_data_0

    :cond_0
    :goto_0
    :pswitch_0
    return-void

    :pswitch_1
    invoke-static {}, Lcom/dchoc/idead/tutorial/TutorialFlow;->isCompleted()Z

    move-result v0

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/dchoc/idead/characters/PlayerCharacter;->mType:I

    const/4 v1, 0x7

    if-eq v0, v1, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/characters/PlayerCharacter;->mTile:Lcom/dchoc/idead/isometric/IsometricTile;

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/dchoc/idead/characters/PlayerCharacter;->mScene:Lcom/dchoc/idead/isometric/IsometricScene;

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricScene;->setUpdateHiddenObjects()V

    iget-object v0, p0, Lcom/dchoc/idead/characters/PlayerCharacter;->mTile:Lcom/dchoc/idead/isometric/IsometricTile;

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricTile;->getColumn()I

    move-result v6

    iget-object v0, p0, Lcom/dchoc/idead/characters/PlayerCharacter;->mTile:Lcom/dchoc/idead/isometric/IsometricTile;

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricTile;->getRow()I

    move-result v7

    move v5, v4

    :goto_1
    if-ge v5, v11, :cond_4

    move v3, v4

    :goto_2
    if-ge v3, v11, :cond_3

    iget-object v0, p0, Lcom/dchoc/idead/characters/PlayerCharacter;->mScene:Lcom/dchoc/idead/isometric/IsometricScene;

    add-int v1, v6, v5

    add-int v8, v7, v3

    invoke-virtual {v0, v1, v8}, Lcom/dchoc/idead/isometric/IsometricScene;->getTile(II)Lcom/dchoc/idead/isometric/IsometricTile;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricTile;->getObjects()Ljava/util/Vector;

    move-result-object v8

    move v1, v2

    :goto_3
    invoke-virtual {v8}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_2

    invoke-virtual {v8, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/isometric/IsometricObject;

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricObject;->getType()I

    move-result v9

    const/4 v10, 0x2

    if-ne v9, v10, :cond_1

    check-cast v0, Lcom/dchoc/idead/characters/ZombieCharacter;

    invoke-virtual {v0}, Lcom/dchoc/idead/characters/ZombieCharacter;->isFollowing()Z

    move-result v9

    if-nez v9, :cond_1

    invoke-virtual {v0}, Lcom/dchoc/idead/characters/ZombieCharacter;->isFreezed()Z

    move-result v9

    if-nez v9, :cond_1

    invoke-virtual {v0}, Lcom/dchoc/idead/characters/ZombieCharacter;->isZombieBoss()Z

    move-result v9

    if-nez v9, :cond_1

    invoke-virtual {v0}, Lcom/dchoc/idead/characters/ZombieCharacter;->alert()V

    :cond_1
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_3

    :cond_2
    add-int/lit8 v0, v3, 0x1

    move v3, v0

    goto :goto_2

    :cond_3
    add-int/lit8 v0, v5, 0x1

    move v5, v0

    goto :goto_1

    :cond_4
    iget-object v0, p0, Lcom/dchoc/idead/characters/PlayerCharacter;->mScene:Lcom/dchoc/idead/isometric/IsometricScene;

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricScene;->getAlertedZombies()Ljava/util/Vector;

    move-result-object v1

    :goto_4
    invoke-virtual {v1}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v2, v0, :cond_0

    invoke-virtual {v1, v2}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/characters/ZombieCharacter;

    const/4 v3, 0x6

    invoke-virtual {v0, v3}, Lcom/dchoc/idead/characters/ZombieCharacter;->eventRecieved(I)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    :pswitch_2
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/characters/PlayerCharacter;->cancelActions(Z)V

    goto/16 :goto_0

    :pswitch_data_0
    .packed-switch 0x3
        :pswitch_0
        :pswitch_2
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method public getAttackWeapon()Lcom/dchoc/idead/items/WeaponItem;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/characters/PlayerCharacter;->mAttackWeapon:Lcom/dchoc/idead/items/WeaponItem;

    return-object v0
.end method

.method public getAvatar()Lcom/dchoc/idead/player/AvatarDescription;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/characters/PlayerCharacter;->mAvatar:Lcom/dchoc/idead/player/AvatarDescription;

    return-object v0
.end method

.method public getBoundsHeight()F
    .locals 3

    const/4 v2, 0x0

    iget-object v0, p0, Lcom/dchoc/idead/characters/PlayerCharacter;->mItem:Lcom/dchoc/idead/items/Item;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/Item;->getCollisions()[Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    if-eqz v0, :cond_0

    aget-object v1, v0, v2

    invoke-virtual {v1, v2}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    if-eqz v1, :cond_0

    aget-object v0, v0, v2

    invoke-virtual {v0, v2}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v0

    int-to-float v0, v0

    :goto_0
    return v0

    :cond_0
    invoke-super {p0}, Lcom/dchoc/idead/characters/CharacterObject;->getBoundsHeight()F

    move-result v0

    goto :goto_0
.end method

.method public getBoundsWidth()F
    .locals 3

    const/4 v2, 0x0

    iget-object v0, p0, Lcom/dchoc/idead/characters/PlayerCharacter;->mItem:Lcom/dchoc/idead/items/Item;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/Item;->getCollisions()[Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    if-eqz v0, :cond_0

    aget-object v1, v0, v2

    invoke-virtual {v1, v2}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    if-eqz v1, :cond_0

    aget-object v0, v0, v2

    invoke-virtual {v0, v2}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v0

    int-to-float v0, v0

    :goto_0
    return v0

    :cond_0
    invoke-super {p0}, Lcom/dchoc/idead/characters/CharacterObject;->getBoundsWidth()F

    move-result v0

    goto :goto_0
.end method

.method public getBoundsX()F
    .locals 3

    const/4 v2, 0x0

    iget-object v0, p0, Lcom/dchoc/idead/characters/PlayerCharacter;->mItem:Lcom/dchoc/idead/items/Item;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/Item;->getCollisions()[Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    if-eqz v0, :cond_0

    aget-object v1, v0, v2

    invoke-virtual {v1, v2}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/dchoc/idead/characters/PlayerCharacter;->mToScreen:Lcom/dchoc/math/Vec2;

    invoke-virtual {v1}, Lcom/dchoc/math/Vec2;->getX()F

    move-result v1

    aget-object v0, v0, v2

    invoke-virtual {v0, v2}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v0

    int-to-float v0, v0

    add-float/2addr v0, v1

    :goto_0
    return v0

    :cond_0
    invoke-super {p0}, Lcom/dchoc/idead/characters/CharacterObject;->getBoundsX()F

    move-result v0

    goto :goto_0
.end method

.method public getBoundsY()F
    .locals 3

    const/4 v2, 0x0

    iget-object v0, p0, Lcom/dchoc/idead/characters/PlayerCharacter;->mItem:Lcom/dchoc/idead/items/Item;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/Item;->getCollisions()[Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    if-eqz v0, :cond_0

    aget-object v1, v0, v2

    invoke-virtual {v1, v2}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/dchoc/idead/characters/PlayerCharacter;->mToScreen:Lcom/dchoc/math/Vec2;

    invoke-virtual {v1}, Lcom/dchoc/math/Vec2;->getY()F

    move-result v1

    aget-object v0, v0, v2

    invoke-virtual {v0, v2}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v0

    int-to-float v0, v0

    add-float/2addr v0, v1

    :goto_0
    return v0

    :cond_0
    invoke-super {p0}, Lcom/dchoc/idead/characters/CharacterObject;->getBoundsY()F

    move-result v0

    goto :goto_0
.end method

.method public getCurrentAction()Lcom/dchoc/idead/actions/Action;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/characters/PlayerCharacter;->mCurrentAction:Lcom/dchoc/idead/actions/Action;

    return-object v0
.end method

.method public getLastAction()Lcom/dchoc/idead/actions/Action;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/characters/PlayerCharacter;->mActions:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/characters/PlayerCharacter;->mCurrentAction:Lcom/dchoc/idead/actions/Action;

    :goto_0
    return-object v0

    :cond_0
    iget-object v0, p0, Lcom/dchoc/idead/characters/PlayerCharacter;->mActions:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->lastElement()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/actions/Action;

    goto :goto_0
.end method

.method public hasActionWith(Lcom/dchoc/idead/isometric/IsometricObject;)Z
    .locals 3

    const/4 v2, 0x0

    move v1, v2

    :goto_0
    iget-object v0, p0, Lcom/dchoc/idead/characters/PlayerCharacter;->mActions:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/characters/PlayerCharacter;->mActions:Ljava/util/Vector;

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/actions/Action;

    invoke-virtual {v0}, Lcom/dchoc/idead/actions/Action;->getTarget()Lcom/dchoc/idead/isometric/IsometricObject;

    move-result-object v0

    if-ne v0, p1, :cond_1

    const/4 v2, 0x1

    :cond_0
    return v2

    :cond_1
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0
.end method

.method public hasActions()Z
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/characters/PlayerCharacter;->mCurrentAction:Lcom/dchoc/idead/actions/Action;

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/characters/PlayerCharacter;->mActions:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public hit()V
    .locals 3

    const/4 v2, 0x1

    const/4 v0, 0x4

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/characters/PlayerCharacter;->changeState(I)V

    sget-boolean v0, Lcom/dchoc/DCiDead;->HVGA:Z

    if-nez v0, :cond_0

    iput-boolean v2, p0, Lcom/dchoc/idead/characters/PlayerCharacter;->mDizzy:Z

    const/4 v0, 0x0

    iput v0, p0, Lcom/dchoc/idead/characters/PlayerCharacter;->mDizzyTimer:I

    :cond_0
    const/16 v0, 0xa9a

    const/16 v1, 0x50

    invoke-static {v0, v1, v2}, Lcom/dchoc/idead/missions/MissionManager;->updateCounter(III)V

    const v0, 0x7f040006

    iget-object v1, p0, Lcom/dchoc/idead/characters/PlayerCharacter;->mAvatar:Lcom/dchoc/idead/player/AvatarDescription;

    invoke-virtual {v1}, Lcom/dchoc/idead/player/AvatarDescription;->getGender()I

    move-result v1

    sparse-switch v1, :sswitch_data_0

    :goto_0
    invoke-static {v0}, Lcom/dchoc/iphonewrappers/iWrapper;->playSoundFx(I)V

    return-void

    :sswitch_0
    const v0, 0x7f040004

    goto :goto_0

    :sswitch_1
    const v0, 0x7f040005

    goto :goto_0

    nop

    :sswitch_data_0
    .sparse-switch
        0x2b -> :sswitch_0
        0x782 -> :sswitch_1
    .end sparse-switch
.end method

.method public init(FFLcom/dchoc/idead/items/PlayerItem;Lcom/dchoc/idead/player/AvatarDescription;)V
    .locals 8

    const/4 v7, 0x0

    const/4 v6, 0x0

    iput-object p4, p0, Lcom/dchoc/idead/characters/PlayerCharacter;->mAvatar:Lcom/dchoc/idead/player/AvatarDescription;

    iput-object v7, p0, Lcom/dchoc/idead/characters/PlayerCharacter;->mAttackWeapon:Lcom/dchoc/idead/items/WeaponItem;

    invoke-static {}, Lcom/dchoc/idead/tuner/Tuner;->getPlayerSpeed()F

    move-result v4

    const/4 v5, 0x1

    move-object v0, p0

    move v1, p1

    move v2, p2

    move-object v3, p3

    invoke-super/range {v0 .. v5}, Lcom/dchoc/idead/characters/CharacterObject;->init(FFLcom/dchoc/idead/items/Item;FI)V

    iput-boolean v6, p0, Lcom/dchoc/idead/characters/PlayerCharacter;->mDizzy:Z

    iput v6, p0, Lcom/dchoc/idead/characters/PlayerCharacter;->mDizzyTimer:I

    iget-object v0, p0, Lcom/dchoc/idead/characters/PlayerCharacter;->mActions:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->removeAllElements()V

    iput-object v7, p0, Lcom/dchoc/idead/characters/PlayerCharacter;->mCurrentAction:Lcom/dchoc/idead/actions/Action;

    return-void
.end method

.method public isAttacking()Z
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/characters/PlayerCharacter;->mState:I

    packed-switch v0, :pswitch_data_0

    :pswitch_0
    const/4 v0, 0x0

    :goto_0
    return v0

    :pswitch_1
    const/4 v0, 0x1

    goto :goto_0

    nop

    :pswitch_data_0
    .packed-switch 0x2
        :pswitch_1
        :pswitch_1
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
    .end packed-switch
.end method

.method public isNeighbor()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public isPoolable()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public logicUpdate(I)I
    .locals 3

    const/4 v1, 0x0

    invoke-super {p0, p1}, Lcom/dchoc/idead/characters/CharacterObject;->logicUpdate(I)I

    move-result v0

    if-eqz v0, :cond_0

    :goto_0
    return v0

    :cond_0
    iget-boolean v0, p0, Lcom/dchoc/idead/characters/PlayerCharacter;->mDizzy:Z

    if-eqz v0, :cond_1

    iget v0, p0, Lcom/dchoc/idead/characters/PlayerCharacter;->mDizzyTimer:I

    add-int/2addr v0, p1

    iput v0, p0, Lcom/dchoc/idead/characters/PlayerCharacter;->mDizzyTimer:I

    iget v0, p0, Lcom/dchoc/idead/characters/PlayerCharacter;->mDizzyTimer:I

    const/16 v2, 0x7d0

    if-le v0, v2, :cond_1

    iput-boolean v1, p0, Lcom/dchoc/idead/characters/PlayerCharacter;->mDizzy:Z

    :cond_1
    invoke-virtual {p0, p1}, Lcom/dchoc/idead/characters/PlayerCharacter;->updateActions(I)V

    move v0, v1

    goto :goto_0
.end method

.method public repair()V
    .locals 1

    const/4 v0, 0x7

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/characters/PlayerCharacter;->changeState(I)V

    return-void
.end method

.method public setAvatar(Lcom/dchoc/idead/player/AvatarDescription;)V
    .locals 0

    iput-object p1, p0, Lcom/dchoc/idead/characters/PlayerCharacter;->mAvatar:Lcom/dchoc/idead/player/AvatarDescription;

    return-void
.end method

.method public stop()V
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/characters/PlayerCharacter;->changeState(I)V

    return-void
.end method

.method protected updateActions(I)V
    .locals 6

    const/4 v5, 0x0

    const/4 v4, 0x2

    const/4 v2, 0x0

    const/4 v3, 0x1

    iget-object v0, p0, Lcom/dchoc/idead/characters/PlayerCharacter;->mCurrentAction:Lcom/dchoc/idead/actions/Action;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/dchoc/idead/characters/PlayerCharacter;->mCurrentAction:Lcom/dchoc/idead/actions/Action;

    invoke-virtual {v0}, Lcom/dchoc/idead/actions/Action;->getClickCount()I

    move-result v0

    if-gtz v0, :cond_1

    iget-object v0, p0, Lcom/dchoc/idead/characters/PlayerCharacter;->mCurrentAction:Lcom/dchoc/idead/actions/Action;

    invoke-virtual {v0}, Lcom/dchoc/idead/actions/Action;->isCompleted()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/dchoc/idead/characters/PlayerCharacter;->mCurrentAction:Lcom/dchoc/idead/actions/Action;

    invoke-virtual {v0}, Lcom/dchoc/idead/actions/Action;->getType()I

    move-result v0

    if-eq v0, v3, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/characters/PlayerCharacter;->mCurrentAction:Lcom/dchoc/idead/actions/Action;

    invoke-virtual {v0}, Lcom/dchoc/idead/actions/Action;->getTarget()Lcom/dchoc/idead/isometric/IsometricObject;

    move-result-object v0

    invoke-static {v0}, Lcom/dchoc/hud/HUD;->checkHealthBarAfterAction(Lcom/dchoc/idead/isometric/IsometricObject;)V

    :cond_0
    iget-object v0, p0, Lcom/dchoc/idead/characters/PlayerCharacter;->mCurrentAction:Lcom/dchoc/idead/actions/Action;

    invoke-direct {p0, v0}, Lcom/dchoc/idead/characters/PlayerCharacter;->poolAction(Lcom/dchoc/idead/actions/Action;)V

    iput-object v5, p0, Lcom/dchoc/idead/characters/PlayerCharacter;->mCurrentAction:Lcom/dchoc/idead/actions/Action;

    move v1, v2

    :goto_0
    iget-object v0, p0, Lcom/dchoc/idead/characters/PlayerCharacter;->mActions:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_1

    iget-object v0, p0, Lcom/dchoc/idead/characters/PlayerCharacter;->mActions:Ljava/util/Vector;

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/actions/Action;

    invoke-virtual {v0}, Lcom/dchoc/idead/actions/Action;->prepare()V

    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/dchoc/idead/characters/PlayerCharacter;->mCurrentAction:Lcom/dchoc/idead/actions/Action;

    if-nez v0, :cond_4

    iget-object v0, p0, Lcom/dchoc/idead/characters/PlayerCharacter;->mActions:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_4

    iget-object v0, p0, Lcom/dchoc/idead/characters/PlayerCharacter;->mActions:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->firstElement()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/actions/Action;

    iput-object v0, p0, Lcom/dchoc/idead/characters/PlayerCharacter;->mCurrentAction:Lcom/dchoc/idead/actions/Action;

    iget-object v0, p0, Lcom/dchoc/idead/characters/PlayerCharacter;->mCurrentAction:Lcom/dchoc/idead/actions/Action;

    invoke-virtual {v0}, Lcom/dchoc/idead/actions/Action;->getType()I

    move-result v0

    if-eq v0, v3, :cond_2

    iget-object v0, p0, Lcom/dchoc/idead/characters/PlayerCharacter;->mCurrentAction:Lcom/dchoc/idead/actions/Action;

    invoke-virtual {v0}, Lcom/dchoc/idead/actions/Action;->getType()I

    move-result v0

    if-ne v0, v4, :cond_9

    iget v0, p0, Lcom/dchoc/idead/characters/PlayerCharacter;->mType:I

    const/4 v1, 0x7

    if-eq v0, v1, :cond_9

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getCurrentWeapon()Lcom/dchoc/idead/player/InventoryItem;

    move-result-object v0

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Lcom/dchoc/idead/player/InventoryItem;->getItem()Lcom/dchoc/idead/items/Item;

    move-result-object v1

    if-eqz v1, :cond_9

    invoke-virtual {v0}, Lcom/dchoc/idead/player/InventoryItem;->getItem()Lcom/dchoc/idead/items/Item;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/items/WeaponItem;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/WeaponItem;->getRange()I

    move-result v0

    :goto_1
    iget-object v1, p0, Lcom/dchoc/idead/characters/PlayerCharacter;->mCurrentAction:Lcom/dchoc/idead/actions/Action;

    invoke-virtual {v1}, Lcom/dchoc/idead/actions/Action;->getTarget()Lcom/dchoc/idead/isometric/IsometricObject;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/dchoc/idead/isometric/IsometricUtils;->calculateDistance(Lcom/dchoc/idead/isometric/IsometricObject;Lcom/dchoc/idead/isometric/IsometricObject;)I

    move-result v1

    if-le v1, v0, :cond_8

    iget-object v1, p0, Lcom/dchoc/idead/characters/PlayerCharacter;->mCurrentAction:Lcom/dchoc/idead/actions/Action;

    invoke-virtual {v1}, Lcom/dchoc/idead/actions/Action;->getTarget()Lcom/dchoc/idead/isometric/IsometricObject;

    move-result-object v1

    invoke-static {p0, v1, v0, v3, v3}, Lcom/dchoc/idead/isometric/IsometricUtils;->findClosestTile(Lcom/dchoc/idead/isometric/IsometricObject;Lcom/dchoc/idead/isometric/IsometricObject;IZZ)Lcom/dchoc/idead/isometric/IsometricTile;

    move-result-object v1

    if-eqz v1, :cond_7

    invoke-direct {p0, v3}, Lcom/dchoc/idead/characters/PlayerCharacter;->createAction(I)Lcom/dchoc/idead/actions/Action;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/actions/MoveAction;

    invoke-virtual {v0, p0, v5}, Lcom/dchoc/idead/actions/MoveAction;->init(Lcom/dchoc/idead/characters/PlayerCharacter;Lcom/dchoc/idead/isometric/IsometricObject;)V

    invoke-virtual {v1}, Lcom/dchoc/idead/isometric/IsometricTile;->getX()F

    move-result v3

    invoke-virtual {v1}, Lcom/dchoc/idead/isometric/IsometricTile;->getY()F

    move-result v1

    invoke-virtual {v0, v3, v1}, Lcom/dchoc/idead/actions/MoveAction;->setTarget(FF)V

    invoke-virtual {v0}, Lcom/dchoc/idead/actions/MoveAction;->prepare()V

    iput-object v0, p0, Lcom/dchoc/idead/characters/PlayerCharacter;->mCurrentAction:Lcom/dchoc/idead/actions/Action;

    move v3, v2

    :cond_2
    :goto_2
    if-eqz v3, :cond_3

    iget-object v0, p0, Lcom/dchoc/idead/characters/PlayerCharacter;->mActions:Ljava/util/Vector;

    invoke-virtual {v0, v2}, Ljava/util/Vector;->removeElementAt(I)V

    :cond_3
    iget-object v0, p0, Lcom/dchoc/idead/characters/PlayerCharacter;->mCurrentAction:Lcom/dchoc/idead/actions/Action;

    invoke-virtual {v0}, Lcom/dchoc/idead/actions/Action;->start()V

    :cond_4
    iget-object v0, p0, Lcom/dchoc/idead/characters/PlayerCharacter;->mCurrentAction:Lcom/dchoc/idead/actions/Action;

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcom/dchoc/idead/characters/PlayerCharacter;->mCurrentAction:Lcom/dchoc/idead/actions/Action;

    invoke-virtual {v0}, Lcom/dchoc/idead/actions/Action;->getClickCount()I

    move-result v0

    if-lez v0, :cond_5

    iget-object v0, p0, Lcom/dchoc/idead/characters/PlayerCharacter;->mCurrentAction:Lcom/dchoc/idead/actions/Action;

    invoke-virtual {v0}, Lcom/dchoc/idead/actions/Action;->isCompleted()Z

    move-result v0

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/dchoc/idead/characters/PlayerCharacter;->mCurrentAction:Lcom/dchoc/idead/actions/Action;

    invoke-virtual {v0}, Lcom/dchoc/idead/actions/Action;->prepare()V

    iget-object v0, p0, Lcom/dchoc/idead/characters/PlayerCharacter;->mCurrentAction:Lcom/dchoc/idead/actions/Action;

    invoke-virtual {v0}, Lcom/dchoc/idead/actions/Action;->start()V

    invoke-direct {p0}, Lcom/dchoc/idead/characters/PlayerCharacter;->updateTooltipAtActionStart()V

    :cond_5
    iget-object v0, p0, Lcom/dchoc/idead/characters/PlayerCharacter;->mCurrentAction:Lcom/dchoc/idead/actions/Action;

    invoke-virtual {v0, p1}, Lcom/dchoc/idead/actions/Action;->logicUpdate(I)I

    :cond_6
    :goto_3
    return-void

    :cond_7
    const/16 v0, 0x8b6

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/characters/PlayerCharacter;->addFloater(Ljava/lang/String;)V

    invoke-virtual {p0, v3}, Lcom/dchoc/idead/characters/PlayerCharacter;->cancelActions(Z)V

    goto :goto_3

    :cond_8
    iget-object v0, p0, Lcom/dchoc/idead/characters/PlayerCharacter;->mCurrentAction:Lcom/dchoc/idead/actions/Action;

    invoke-virtual {v0}, Lcom/dchoc/idead/actions/Action;->getType()I

    move-result v0

    if-eq v0, v4, :cond_2

    invoke-direct {p0}, Lcom/dchoc/idead/characters/PlayerCharacter;->updateTooltipAtActionStart()V

    goto :goto_2

    :cond_9
    move v0, v3

    goto :goto_1
.end method

.method public updateHealthBarDamage(I)V
    .locals 4

    const/4 v3, 0x2

    iget-object v0, p0, Lcom/dchoc/idead/characters/PlayerCharacter;->mCurrentAction:Lcom/dchoc/idead/actions/Action;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/characters/PlayerCharacter;->mCurrentAction:Lcom/dchoc/idead/actions/Action;

    invoke-virtual {v0}, Lcom/dchoc/idead/actions/Action;->getTarget()Lcom/dchoc/idead/isometric/IsometricObject;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricObject;->getType()I

    move-result v1

    if-ne v1, v3, :cond_0

    invoke-static {v0}, Lcom/dchoc/hud/HUD;->getHealthBar(Lcom/dchoc/idead/isometric/IsometricObject;)Lcom/dchoc/hud/HealthBar;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Lcom/dchoc/hud/HealthBar;->updateDamage(I)V

    :cond_0
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    iget-object v0, p0, Lcom/dchoc/idead/characters/PlayerCharacter;->mActions:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_2

    iget-object v0, p0, Lcom/dchoc/idead/characters/PlayerCharacter;->mActions:Ljava/util/Vector;

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/actions/Action;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/dchoc/idead/actions/Action;->getTarget()Lcom/dchoc/idead/isometric/IsometricObject;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricObject;->getType()I

    move-result v2

    if-ne v2, v3, :cond_1

    invoke-static {v0}, Lcom/dchoc/hud/HUD;->getHealthBar(Lcom/dchoc/idead/isometric/IsometricObject;)Lcom/dchoc/hud/HealthBar;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {v0, p1}, Lcom/dchoc/hud/HealthBar;->updateDamage(I)V

    :cond_1
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0

    :cond_2
    return-void
.end method
