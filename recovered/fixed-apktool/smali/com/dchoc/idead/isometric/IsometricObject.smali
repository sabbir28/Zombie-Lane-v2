.class public Lcom/dchoc/idead/isometric/IsometricObject;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/dchoc/collection/QuadtreeObject;


# static fields
.field public static final HIGHLIGHT_STATE_END_COUNT:I = 0x1

.field public static final HIGHLIGHT_STATE_NONE:I = -0x1

.field public static final HIGHLIGHT_STATE_START_COUNT:I = 0x0

.field public static final ID_INVALID:I = -0x1

.field public static final TYPES_COUNT:I = 0x8

.field public static final TYPE_CONSTRUCTION:I = 0x0

.field public static final TYPE_DECORATION:I = 0x4

.field public static final TYPE_FARMING:I = 0x6

.field public static final TYPE_FENCE:I = 0x5

.field public static final TYPE_INVALID:I = -0x1

.field public static final TYPE_LOOT:I = 0x3

.field public static final TYPE_NEIGHBOR:I = 0x7

.field public static final TYPE_PLAYER:I = 0x1

.field public static final TYPE_ZOMBIE:I = 0x2

.field private static smAnimationLoaded:Z

.field private static smFixAnimation:Lcom/dchoc/spriteobject/SpriteObject;


# instance fields
.field protected mAlerted:Z

.field protected mAnimations:Lcom/dchoc/idead/animation/Animations;

.field private mDrawId:S

.field private mFixTimer:I

.field private mFixing:Z

.field protected mGfxProfile:I

.field private mHiddenId:S

.field private mHighlightColor:I

.field protected mHighlightState:I

.field protected mHighlightTimer:I

.field protected mHighlighted:Z

.field protected mID:I

.field private mIndex:I

.field public mItem:Lcom/dchoc/idead/items/Item;

.field private mNode:Lcom/dchoc/collection/QuadtreeNode;

.field public mPosition:Lcom/dchoc/math/Vec2;

.field protected mRewardItem:Lcom/dchoc/idead/items/Item;

.field protected mScene:Lcom/dchoc/idead/isometric/IsometricScene;

.field protected mShadowAnimation:Lcom/dchoc/spriteobject/SpriteObject;

.field protected mTile:Lcom/dchoc/idead/isometric/IsometricTile;

.field protected mToScreen:Lcom/dchoc/math/Vec2;

.field protected mType:I

.field private mVisibleId:S


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x0

    sput-boolean v0, Lcom/dchoc/idead/isometric/IsometricObject;->smAnimationLoaded:Z

    return-void
.end method

.method public constructor <init>(Lcom/dchoc/idead/isometric/IsometricScene;I)V
    .locals 3

    const/4 v2, 0x1

    const/4 v1, 0x0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dchoc/idead/isometric/IsometricObject;->mScene:Lcom/dchoc/idead/isometric/IsometricScene;

    iput p2, p0, Lcom/dchoc/idead/isometric/IsometricObject;->mType:I

    const/4 v0, 0x2

    if-ne p2, v0, :cond_1

    new-instance v0, Lcom/dchoc/idead/animation/ZombieAnimations;

    invoke-direct {v0, v1}, Lcom/dchoc/idead/animation/ZombieAnimations;-><init>(I)V

    iput-object v0, p0, Lcom/dchoc/idead/isometric/IsometricObject;->mAnimations:Lcom/dchoc/idead/animation/Animations;

    :goto_0
    new-instance v0, Lcom/dchoc/math/Vec2;

    invoke-direct {v0}, Lcom/dchoc/math/Vec2;-><init>()V

    iput-object v0, p0, Lcom/dchoc/idead/isometric/IsometricObject;->mPosition:Lcom/dchoc/math/Vec2;

    new-instance v0, Lcom/dchoc/math/Vec2;

    invoke-direct {v0}, Lcom/dchoc/math/Vec2;-><init>()V

    iput-object v0, p0, Lcom/dchoc/idead/isometric/IsometricObject;->mToScreen:Lcom/dchoc/math/Vec2;

    const/4 v0, -0x1

    iput v0, p0, Lcom/dchoc/idead/isometric/IsometricObject;->mHighlightState:I

    sget-boolean v0, Lcom/dchoc/idead/isometric/IsometricObject;->smAnimationLoaded:Z

    if-nez v0, :cond_0

    const v0, 0x10543

    iget v1, p0, Lcom/dchoc/idead/isometric/IsometricObject;->mGfxProfile:I

    invoke-static {v0, v1}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(II)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    sput-object v0, Lcom/dchoc/idead/isometric/IsometricObject;->smFixAnimation:Lcom/dchoc/spriteobject/SpriteObject;

    sput-boolean v2, Lcom/dchoc/idead/isometric/IsometricObject;->smAnimationLoaded:Z

    :cond_0
    return-void

    :cond_1
    if-ne p2, v2, :cond_2

    new-instance v0, Lcom/dchoc/idead/animation/PlayerAnimations;

    invoke-direct {v0, v1}, Lcom/dchoc/idead/animation/PlayerAnimations;-><init>(I)V

    iput-object v0, p0, Lcom/dchoc/idead/isometric/IsometricObject;->mAnimations:Lcom/dchoc/idead/animation/Animations;

    goto :goto_0

    :cond_2
    if-nez p2, :cond_3

    new-instance v0, Lcom/dchoc/idead/animation/ConstructionAnimations;

    invoke-direct {v0}, Lcom/dchoc/idead/animation/ConstructionAnimations;-><init>()V

    iput-object v0, p0, Lcom/dchoc/idead/isometric/IsometricObject;->mAnimations:Lcom/dchoc/idead/animation/Animations;

    goto :goto_0

    :cond_3
    new-instance v0, Lcom/dchoc/idead/animation/Animations;

    invoke-direct {v0}, Lcom/dchoc/idead/animation/Animations;-><init>()V

    iput-object v0, p0, Lcom/dchoc/idead/isometric/IsometricObject;->mAnimations:Lcom/dchoc/idead/animation/Animations;

    goto :goto_0
.end method


# virtual methods
.method protected changeHighlightState(I)V
    .locals 5

    const/4 v4, 0x2

    const/4 v3, 0x1

    const/4 v2, 0x0

    invoke-virtual {p0}, Lcom/dchoc/idead/isometric/IsometricObject;->getPlayer()Lcom/dchoc/idead/characters/PlayerCharacter;

    move-result-object v0

    packed-switch p1, :pswitch_data_0

    :cond_0
    :goto_0
    iput p1, p0, Lcom/dchoc/idead/isometric/IsometricObject;->mHighlightState:I

    return-void

    :pswitch_0
    invoke-virtual {v0, p0}, Lcom/dchoc/idead/characters/PlayerCharacter;->hasActionWith(Lcom/dchoc/idead/isometric/IsometricObject;)Z

    move-result v0

    if-nez v0, :cond_2

    invoke-static {p0}, Lcom/dchoc/hud/HUD;->getHealthBar(Lcom/dchoc/idead/isometric/IsometricObject;)Lcom/dchoc/hud/HealthBar;

    move-result-object v0

    if-nez v0, :cond_1

    invoke-virtual {p0, v2}, Lcom/dchoc/idead/isometric/IsometricObject;->setHighlighted(Z)V

    goto :goto_0

    :cond_1
    invoke-virtual {v0}, Lcom/dchoc/hud/HealthBar;->getTouchType()I

    move-result v0

    if-eq v0, v4, :cond_0

    invoke-virtual {p0, v2}, Lcom/dchoc/idead/isometric/IsometricObject;->setHighlighted(Z)V

    goto :goto_0

    :cond_2
    invoke-virtual {p0}, Lcom/dchoc/idead/isometric/IsometricObject;->getType()I

    move-result v0

    if-nez v0, :cond_0

    move-object v0, p0

    check-cast v0, Lcom/dchoc/idead/objects/ConstructionObject;

    invoke-virtual {v0}, Lcom/dchoc/idead/objects/ConstructionObject;->isCompleted()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0, v2}, Lcom/dchoc/idead/isometric/IsometricObject;->setHighlighted(Z)V

    goto :goto_0

    :pswitch_1
    const/16 v0, 0xc8

    iput v0, p0, Lcom/dchoc/idead/isometric/IsometricObject;->mHighlightTimer:I

    goto :goto_0

    :pswitch_2
    invoke-virtual {p0, v3}, Lcom/dchoc/idead/isometric/IsometricObject;->setHighlighted(Z)V

    const/16 v0, 0x3e8

    iput v0, p0, Lcom/dchoc/idead/isometric/IsometricObject;->mHighlightTimer:I

    invoke-virtual {p0}, Lcom/dchoc/idead/isometric/IsometricObject;->showHealthBar()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0}, Lcom/dchoc/hud/HUD;->getHealthBar(Lcom/dchoc/idead/isometric/IsometricObject;)Lcom/dchoc/hud/HealthBar;

    move-result-object v0

    if-eqz v0, :cond_3

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/dchoc/hud/HealthBar;->getTouchType()I

    move-result v1

    if-eq v1, v3, :cond_0

    invoke-virtual {v0}, Lcom/dchoc/hud/HealthBar;->getTouchType()I

    move-result v0

    if-eq v0, v4, :cond_0

    :cond_3
    const/4 v0, 0x5

    invoke-static {p0, v0, v2}, Lcom/dchoc/hud/HUD;->createHealthBar(Lcom/dchoc/idead/isometric/IsometricObject;IZ)V

    goto :goto_0

    nop

    :pswitch_data_0
    .packed-switch -0x1
        :pswitch_0
        :pswitch_1
        :pswitch_2
    .end packed-switch
.end method

.method protected changeTile(Lcom/dchoc/idead/isometric/IsometricTile;)V
    .locals 9

    const/4 v8, 0x1

    const/4 v1, 0x0

    invoke-virtual {p0}, Lcom/dchoc/idead/isometric/IsometricObject;->getTileSizeX()I

    move-result v3

    invoke-virtual {p0}, Lcom/dchoc/idead/isometric/IsometricObject;->getTileSizeY()I

    move-result v4

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricObject;->mTile:Lcom/dchoc/idead/isometric/IsometricTile;

    if-eqz v0, :cond_2

    move v2, v1

    :goto_0
    if-ge v2, v3, :cond_2

    move v0, v1

    :goto_1
    if-ge v0, v4, :cond_1

    iget-object v5, p0, Lcom/dchoc/idead/isometric/IsometricObject;->mScene:Lcom/dchoc/idead/isometric/IsometricScene;

    iget-object v6, p0, Lcom/dchoc/idead/isometric/IsometricObject;->mTile:Lcom/dchoc/idead/isometric/IsometricTile;

    invoke-virtual {v6}, Lcom/dchoc/idead/isometric/IsometricTile;->getColumn()I

    move-result v6

    add-int/2addr v6, v2

    iget-object v7, p0, Lcom/dchoc/idead/isometric/IsometricObject;->mTile:Lcom/dchoc/idead/isometric/IsometricTile;

    invoke-virtual {v7}, Lcom/dchoc/idead/isometric/IsometricTile;->getRow()I

    move-result v7

    sub-int/2addr v7, v0

    invoke-virtual {v5, v6, v7}, Lcom/dchoc/idead/isometric/IsometricScene;->getTile(II)Lcom/dchoc/idead/isometric/IsometricTile;

    move-result-object v5

    if-eqz v5, :cond_0

    invoke-virtual {v5, p0}, Lcom/dchoc/idead/isometric/IsometricTile;->removeObject(Lcom/dchoc/idead/isometric/IsometricObject;)V

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_1
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_0

    :cond_2
    if-eqz p1, :cond_5

    move v2, v1

    :goto_2
    if-ge v2, v3, :cond_5

    move v0, v1

    :goto_3
    if-ge v0, v4, :cond_4

    iget-object v5, p0, Lcom/dchoc/idead/isometric/IsometricObject;->mScene:Lcom/dchoc/idead/isometric/IsometricScene;

    invoke-virtual {p1}, Lcom/dchoc/idead/isometric/IsometricTile;->getColumn()I

    move-result v6

    add-int/2addr v6, v2

    invoke-virtual {p1}, Lcom/dchoc/idead/isometric/IsometricTile;->getRow()I

    move-result v7

    sub-int/2addr v7, v0

    invoke-virtual {v5, v6, v7}, Lcom/dchoc/idead/isometric/IsometricScene;->getTile(II)Lcom/dchoc/idead/isometric/IsometricTile;

    move-result-object v5

    if-eqz v5, :cond_3

    invoke-virtual {v5, p0}, Lcom/dchoc/idead/isometric/IsometricTile;->addObject(Lcom/dchoc/idead/isometric/IsometricObject;)V

    :cond_3
    add-int/lit8 v0, v0, 0x1

    goto :goto_3

    :cond_4
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_2

    :cond_5
    if-gt v3, v8, :cond_6

    if-le v4, v8, :cond_7

    :cond_6
    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricObject;->mScene:Lcom/dchoc/idead/isometric/IsometricScene;

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricScene;->setUpdateDeferredTiles()V

    :cond_7
    iget v0, p0, Lcom/dchoc/idead/isometric/IsometricObject;->mType:I

    const/4 v1, 0x5

    if-ne v0, v1, :cond_8

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricObject;->mScene:Lcom/dchoc/idead/isometric/IsometricScene;

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricScene;->setUpdateFences()V

    :cond_8
    iput-object p1, p0, Lcom/dchoc/idead/isometric/IsometricObject;->mTile:Lcom/dchoc/idead/isometric/IsometricTile;

    return-void
.end method

.method public doDraw(Lcom/dchoc/idead/isometric/Camera;)V
    .locals 9

    const v8, 0x44606060

    const/4 v7, 0x1

    const/4 v6, 0x0

    const/high16 v5, 0x40a00000    # 5.0f

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricObject;->mToScreen:Lcom/dchoc/math/Vec2;

    invoke-virtual {v0}, Lcom/dchoc/math/Vec2;->getX()F

    move-result v0

    invoke-virtual {p1}, Lcom/dchoc/idead/isometric/Camera;->getX()F

    move-result v1

    sub-float/2addr v0, v1

    iget-object v1, p0, Lcom/dchoc/idead/isometric/IsometricObject;->mToScreen:Lcom/dchoc/math/Vec2;

    invoke-virtual {v1}, Lcom/dchoc/math/Vec2;->getY()F

    move-result v1

    invoke-virtual {p1}, Lcom/dchoc/idead/isometric/Camera;->getY()F

    move-result v2

    sub-float/2addr v1, v2

    sget-boolean v2, Lcom/dchoc/idead/tuner/Tuner;->DRAW_SHADOWS:Z

    if-eqz v2, :cond_1

    iget-object v2, p0, Lcom/dchoc/idead/isometric/IsometricObject;->mShadowAnimation:Lcom/dchoc/spriteobject/SpriteObject;

    if-eqz v2, :cond_1

    invoke-virtual {p0}, Lcom/dchoc/idead/isometric/IsometricObject;->isHidden()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-static {}, Lcom/dchoc/opengl/OGL;->pushParameters()Lcom/dchoc/opengl/OGLParameters;

    invoke-static {v8}, Lcom/dchoc/opengl/OGL;->setColorModification(I)V

    :cond_0
    iget-object v2, p0, Lcom/dchoc/idead/isometric/IsometricObject;->mShadowAnimation:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v2, v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;->draw(FF)V

    invoke-virtual {p0}, Lcom/dchoc/idead/isometric/IsometricObject;->isHidden()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-static {}, Lcom/dchoc/opengl/OGL;->popParameters()V

    :cond_1
    iget-boolean v2, p0, Lcom/dchoc/idead/isometric/IsometricObject;->mAlerted:Z

    if-eqz v2, :cond_2

    iget-boolean v2, p0, Lcom/dchoc/idead/isometric/IsometricObject;->mHighlighted:Z

    if-nez v2, :cond_2

    invoke-static {}, Lcom/dchoc/opengl/OGL;->pushParameters()Lcom/dchoc/opengl/OGLParameters;

    const/high16 v2, -0x10000

    invoke-static {v2}, Lcom/dchoc/opengl/OGL;->setColorModification(I)V

    iget-object v2, p0, Lcom/dchoc/idead/isometric/IsometricObject;->mAnimations:Lcom/dchoc/idead/animation/Animations;

    invoke-virtual {v2}, Lcom/dchoc/idead/animation/Animations;->getAnimationFrameWidth()I

    move-result v2

    int-to-float v2, v2

    iget-object v3, p0, Lcom/dchoc/idead/isometric/IsometricObject;->mAnimations:Lcom/dchoc/idead/animation/Animations;

    invoke-virtual {v3}, Lcom/dchoc/idead/animation/Animations;->getAnimationFrameHeight()I

    move-result v3

    int-to-float v3, v3

    add-float v4, v2, v5

    div-float v2, v4, v2

    add-float v4, v3, v5

    div-float/2addr v4, v3

    invoke-static {v2, v4}, Lcom/dchoc/opengl/OGL;->setScale(FF)V

    iget-object v2, p0, Lcom/dchoc/idead/isometric/IsometricObject;->mAnimations:Lcom/dchoc/idead/animation/Animations;

    const/high16 v5, 0x3f800000    # 1.0f

    sub-float/2addr v4, v5

    mul-float/2addr v3, v4

    const/high16 v4, 0x3f000000    # 0.5f

    mul-float/2addr v3, v4

    add-float/2addr v3, v1

    invoke-virtual {v2, v0, v3}, Lcom/dchoc/idead/animation/Animations;->doDraw(FF)V

    invoke-static {}, Lcom/dchoc/opengl/OGL;->popParameters()V

    :cond_2
    iget-boolean v2, p0, Lcom/dchoc/idead/isometric/IsometricObject;->mHighlighted:Z

    if-eqz v2, :cond_6

    invoke-static {}, Lcom/dchoc/opengl/OGL;->pushParameters()Lcom/dchoc/opengl/OGLParameters;

    iget v2, p0, Lcom/dchoc/idead/isometric/IsometricObject;->mHighlightColor:I

    sparse-switch v2, :sswitch_data_0

    iget v2, p0, Lcom/dchoc/idead/isometric/IsometricObject;->mHighlightColor:I

    invoke-static {v2}, Lcom/dchoc/opengl/OGL;->setColorModification(I)V

    :cond_3
    :goto_0
    iget-object v2, p0, Lcom/dchoc/idead/isometric/IsometricObject;->mAnimations:Lcom/dchoc/idead/animation/Animations;

    invoke-virtual {v2, v0, v1}, Lcom/dchoc/idead/animation/Animations;->doDraw(FF)V

    iget-boolean v2, p0, Lcom/dchoc/idead/isometric/IsometricObject;->mHighlighted:Z

    if-eqz v2, :cond_7

    invoke-static {}, Lcom/dchoc/opengl/OGL;->popParameters()V

    :cond_4
    :goto_1
    iget-boolean v2, p0, Lcom/dchoc/idead/isometric/IsometricObject;->mFixing:Z

    if-eqz v2, :cond_5

    sget-object v2, Lcom/dchoc/idead/isometric/IsometricObject;->smFixAnimation:Lcom/dchoc/spriteobject/SpriteObject;

    iget v3, p0, Lcom/dchoc/idead/isometric/IsometricObject;->mFixTimer:I

    invoke-virtual {v2, v3}, Lcom/dchoc/spriteobject/SpriteObject;->setElapsedTime(I)V

    sget-object v2, Lcom/dchoc/idead/isometric/IsometricObject;->smFixAnimation:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v2, v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;->draw(FF)V

    :cond_5
    return-void

    :sswitch_0
    iget v2, p0, Lcom/dchoc/idead/isometric/IsometricObject;->mHighlightColor:I

    invoke-static {v2}, Lcom/dchoc/opengl/OGL;->setColorModification(I)V

    sget-object v2, Lcom/dchoc/idead/isometric/IsometricScene;->smGreenGlow:Lcom/dchoc/spriteobject/SpriteObject;

    if-eqz v2, :cond_3

    sget-object v2, Lcom/dchoc/idead/isometric/IsometricScene;->smGreenGlow:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/SpriteObject;->getCurrentAnimationData()Lcom/dchoc/spriteobject/Animation;

    move-result-object v2

    if-eqz v2, :cond_3

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/Animation;->hasTimeline()Z

    move-result v3

    if-eqz v3, :cond_3

    sget-object v3, Lcom/dchoc/idead/isometric/IsometricScene;->smGreenGlow:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/SpriteObject;->getElapsedTime()I

    move-result v3

    invoke-virtual {v2, v6, v3, v7}, Lcom/dchoc/spriteobject/Animation;->getTimelineValue(IIZ)I

    move-result v2

    invoke-static {v2}, Lcom/dchoc/opengl/OGL;->setColorModification(I)V

    goto :goto_0

    :sswitch_1
    iget v2, p0, Lcom/dchoc/idead/isometric/IsometricObject;->mHighlightColor:I

    invoke-static {v2}, Lcom/dchoc/opengl/OGL;->setColorModification(I)V

    sget-object v2, Lcom/dchoc/idead/isometric/IsometricScene;->smRedGlow:Lcom/dchoc/spriteobject/SpriteObject;

    if-eqz v2, :cond_3

    sget-object v2, Lcom/dchoc/idead/isometric/IsometricScene;->smRedGlow:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/SpriteObject;->getCurrentAnimationData()Lcom/dchoc/spriteobject/Animation;

    move-result-object v2

    if-eqz v2, :cond_3

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/Animation;->hasTimeline()Z

    move-result v3

    if-eqz v3, :cond_3

    sget-object v3, Lcom/dchoc/idead/isometric/IsometricScene;->smRedGlow:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/SpriteObject;->getElapsedTime()I

    move-result v3

    invoke-virtual {v2, v6, v3, v7}, Lcom/dchoc/spriteobject/Animation;->getTimelineValue(IIZ)I

    move-result v2

    invoke-static {v2}, Lcom/dchoc/opengl/OGL;->setColorModification(I)V

    goto :goto_0

    :sswitch_2
    const v2, -0x449f9fa0

    invoke-static {v2}, Lcom/dchoc/opengl/OGL;->setColorModification(I)V

    goto :goto_0

    :cond_6
    invoke-virtual {p0}, Lcom/dchoc/idead/isometric/IsometricObject;->isHidden()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-static {}, Lcom/dchoc/opengl/OGL;->pushParameters()Lcom/dchoc/opengl/OGLParameters;

    invoke-static {v8}, Lcom/dchoc/opengl/OGL;->setColorModification(I)V

    goto :goto_0

    :cond_7
    invoke-virtual {p0}, Lcom/dchoc/idead/isometric/IsometricObject;->isHidden()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-static {}, Lcom/dchoc/opengl/OGL;->popParameters()V

    goto :goto_1

    nop

    :sswitch_data_0
    .sparse-switch
        -0x449f00a0 -> :sswitch_0
        -0x44009fa0 -> :sswitch_1
        -0x7f7f80 -> :sswitch_2
    .end sparse-switch
.end method

.method public fix(Z)V
    .locals 2

    const/4 v1, 0x0

    if-eqz p1, :cond_0

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/dchoc/idead/isometric/IsometricObject;->mFixing:Z

    iput v1, p0, Lcom/dchoc/idead/isometric/IsometricObject;->mFixTimer:I

    :goto_0
    return-void

    :cond_0
    iput-boolean v1, p0, Lcom/dchoc/idead/isometric/IsometricObject;->mFixing:Z

    goto :goto_0
.end method

.method public getAnimations()Lcom/dchoc/idead/animation/Animations;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricObject;->mAnimations:Lcom/dchoc/idead/animation/Animations;

    return-object v0
.end method

.method public getBoundsHeight()F
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricObject;->mItem:Lcom/dchoc/idead/items/Item;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/Item;->getBounds()Lcom/dchoc/math/Rect2;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/math/Rect2;->getHeight()F

    move-result v0

    return v0
.end method

.method public getBoundsWidth()F
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricObject;->mItem:Lcom/dchoc/idead/items/Item;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/Item;->getBounds()Lcom/dchoc/math/Rect2;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/math/Rect2;->getWidth()F

    move-result v0

    return v0
.end method

.method public getBoundsX()F
    .locals 2

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricObject;->mToScreen:Lcom/dchoc/math/Vec2;

    invoke-virtual {v0}, Lcom/dchoc/math/Vec2;->getX()F

    move-result v0

    iget-object v1, p0, Lcom/dchoc/idead/isometric/IsometricObject;->mItem:Lcom/dchoc/idead/items/Item;

    invoke-virtual {v1}, Lcom/dchoc/idead/items/Item;->getBounds()Lcom/dchoc/math/Rect2;

    move-result-object v1

    invoke-virtual {v1}, Lcom/dchoc/math/Rect2;->getX()F

    move-result v1

    add-float/2addr v0, v1

    return v0
.end method

.method public getBoundsY()F
    .locals 2

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricObject;->mToScreen:Lcom/dchoc/math/Vec2;

    invoke-virtual {v0}, Lcom/dchoc/math/Vec2;->getY()F

    move-result v0

    iget-object v1, p0, Lcom/dchoc/idead/isometric/IsometricObject;->mItem:Lcom/dchoc/idead/items/Item;

    invoke-virtual {v1}, Lcom/dchoc/idead/items/Item;->getBounds()Lcom/dchoc/math/Rect2;

    move-result-object v1

    invoke-virtual {v1}, Lcom/dchoc/math/Rect2;->getY()F

    move-result v1

    add-float/2addr v0, v1

    return v0
.end method

.method public getCollision()Lcom/dchoc/spriteobject/SpriteObject;
    .locals 2

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricObject;->mItem:Lcom/dchoc/idead/items/Item;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/Item;->getCollisions()[Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    if-eqz v0, :cond_0

    array-length v1, v0

    if-lez v1, :cond_0

    const/4 v1, 0x0

    aget-object v0, v0, v1

    :goto_0
    return-object v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public getDeferringObject()Lcom/dchoc/idead/isometric/IsometricObject;
    .locals 2

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricObject;->mTile:Lcom/dchoc/idead/isometric/IsometricTile;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricObject;->mTile:Lcom/dchoc/idead/isometric/IsometricTile;

    iget-object v1, p0, Lcom/dchoc/idead/isometric/IsometricObject;->mItem:Lcom/dchoc/idead/items/Item;

    invoke-virtual {v1}, Lcom/dchoc/idead/items/Item;->getLayer()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/dchoc/idead/isometric/IsometricTile;->getDeferring(I)Lcom/dchoc/idead/isometric/IsometricObject;

    move-result-object v0

    :goto_0
    return-object v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public getDrawId()S
    .locals 1

    iget-short v0, p0, Lcom/dchoc/idead/isometric/IsometricObject;->mDrawId:S

    return v0
.end method

.method public getID()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/isometric/IsometricObject;->mID:I

    return v0
.end method

.method public getIndex()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/isometric/IsometricObject;->mIndex:I

    return v0
.end method

.method public getItem()Lcom/dchoc/idead/items/Item;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricObject;->mItem:Lcom/dchoc/idead/items/Item;

    return-object v0
.end method

.method public getLayer()I
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricObject;->mItem:Lcom/dchoc/idead/items/Item;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/Item;->getLayer()I

    move-result v0

    return v0
.end method

.method public getNode()Lcom/dchoc/collection/QuadtreeNode;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricObject;->mNode:Lcom/dchoc/collection/QuadtreeNode;

    return-object v0
.end method

.method protected getPlayer()Lcom/dchoc/idead/characters/PlayerCharacter;
    .locals 1

    invoke-static {}, Lcom/dchoc/idead/GameEngine;->getInstance()Lcom/dchoc/idead/GameEngine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/GameEngine;->getScene()Lcom/dchoc/idead/isometric/IsometricScene;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricScene;->getPlayer()Lcom/dchoc/idead/characters/PlayerCharacter;

    move-result-object v0

    return-object v0
.end method

.method public getRewardItem()Lcom/dchoc/idead/items/Item;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricObject;->mRewardItem:Lcom/dchoc/idead/items/Item;

    return-object v0
.end method

.method public getScreenX()F
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricObject;->mToScreen:Lcom/dchoc/math/Vec2;

    invoke-virtual {v0}, Lcom/dchoc/math/Vec2;->getX()F

    move-result v0

    return v0
.end method

.method public getScreenY()F
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricObject;->mToScreen:Lcom/dchoc/math/Vec2;

    invoke-virtual {v0}, Lcom/dchoc/math/Vec2;->getY()F

    move-result v0

    return v0
.end method

.method public getTile()Lcom/dchoc/idead/isometric/IsometricTile;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricObject;->mTile:Lcom/dchoc/idead/isometric/IsometricTile;

    return-object v0
.end method

.method public getTileSizeX()I
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricObject;->mItem:Lcom/dchoc/idead/items/Item;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/Item;->getTileSizeX()I

    move-result v0

    return v0
.end method

.method public getTileSizeY()I
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricObject;->mItem:Lcom/dchoc/idead/items/Item;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/Item;->getTileSizeY()I

    move-result v0

    return v0
.end method

.method public getTileSizeZ()I
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricObject;->mItem:Lcom/dchoc/idead/items/Item;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/Item;->getTileSizeZ()I

    move-result v0

    return v0
.end method

.method public getType()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/isometric/IsometricObject;->mType:I

    return v0
.end method

.method public getVisibleId()S
    .locals 1

    iget-short v0, p0, Lcom/dchoc/idead/isometric/IsometricObject;->mVisibleId:S

    return v0
.end method

.method public getX()F
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricObject;->mPosition:Lcom/dchoc/math/Vec2;

    invoke-virtual {v0}, Lcom/dchoc/math/Vec2;->getX()F

    move-result v0

    return v0
.end method

.method public getY()F
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricObject;->mPosition:Lcom/dchoc/math/Vec2;

    invoke-virtual {v0}, Lcom/dchoc/math/Vec2;->getY()F

    move-result v0

    return v0
.end method

.method public init(FFLcom/dchoc/idead/items/Item;)V
    .locals 3

    const/4 v2, -0x1

    const/4 v1, 0x0

    iput v2, p0, Lcom/dchoc/idead/isometric/IsometricObject;->mID:I

    iput-short v1, p0, Lcom/dchoc/idead/isometric/IsometricObject;->mDrawId:S

    iput-short v1, p0, Lcom/dchoc/idead/isometric/IsometricObject;->mVisibleId:S

    iput-short v1, p0, Lcom/dchoc/idead/isometric/IsometricObject;->mHiddenId:S

    iput-boolean v1, p0, Lcom/dchoc/idead/isometric/IsometricObject;->mHighlighted:Z

    iput-boolean v1, p0, Lcom/dchoc/idead/isometric/IsometricObject;->mAlerted:Z

    iput-object p3, p0, Lcom/dchoc/idead/isometric/IsometricObject;->mItem:Lcom/dchoc/idead/items/Item;

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/dchoc/idead/isometric/IsometricObject;->mRewardItem:Lcom/dchoc/idead/items/Item;

    iput-boolean v1, p0, Lcom/dchoc/idead/isometric/IsometricObject;->mFixing:Z

    iput v1, p0, Lcom/dchoc/idead/isometric/IsometricObject;->mFixTimer:I

    invoke-static {}, Lcom/dchoc/iphonewrappers/DeviceWrapper;->useHDIngameGraphics()Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x2

    :goto_0
    iput v0, p0, Lcom/dchoc/idead/isometric/IsometricObject;->mGfxProfile:I

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricObject;->mAnimations:Lcom/dchoc/idead/animation/Animations;

    invoke-virtual {v0, p0}, Lcom/dchoc/idead/animation/Animations;->init(Lcom/dchoc/idead/isometric/IsometricObject;)V

    invoke-virtual {p3}, Lcom/dchoc/idead/items/Item;->getShadowAnimation()I

    move-result v0

    if-eqz v0, :cond_0

    if-eq v0, v2, :cond_0

    const v1, 0x100cc

    if-ne v0, v1, :cond_2

    iget v1, p0, Lcom/dchoc/idead/isometric/IsometricObject;->mGfxProfile:I

    invoke-static {v0, v1}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(II)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/idead/isometric/IsometricObject;->mShadowAnimation:Lcom/dchoc/spriteobject/SpriteObject;

    :cond_0
    :goto_1
    invoke-virtual {p0, p1, p2}, Lcom/dchoc/idead/isometric/IsometricObject;->setPosition(FF)V

    return-void

    :cond_1
    const/4 v0, 0x1

    goto :goto_0

    :cond_2
    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/idead/isometric/IsometricObject;->mShadowAnimation:Lcom/dchoc/spriteobject/SpriteObject;

    goto :goto_1
.end method

.method public isAlerted()Z
    .locals 1

    iget-boolean v0, p0, Lcom/dchoc/idead/isometric/IsometricObject;->mAlerted:Z

    return v0
.end method

.method public isDeferring()Z
    .locals 2

    const/4 v0, 0x1

    invoke-virtual {p0}, Lcom/dchoc/idead/isometric/IsometricObject;->getTileSizeX()I

    move-result v1

    if-gt v1, v0, :cond_0

    invoke-virtual {p0}, Lcom/dchoc/idead/isometric/IsometricObject;->getTileSizeY()I

    move-result v1

    if-le v1, v0, :cond_1

    :cond_0
    :goto_0
    return v0

    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isFloor()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public isHidden()Z
    .locals 2

    iget-short v0, p0, Lcom/dchoc/idead/isometric/IsometricObject;->mHiddenId:S

    iget-object v1, p0, Lcom/dchoc/idead/isometric/IsometricObject;->mScene:Lcom/dchoc/idead/isometric/IsometricScene;

    invoke-virtual {v1}, Lcom/dchoc/idead/isometric/IsometricScene;->getHiddenID()S

    move-result v1

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isHiddenable()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public isHighlighted()Z
    .locals 1

    iget-boolean v0, p0, Lcom/dchoc/idead/isometric/IsometricObject;->mHighlighted:Z

    return v0
.end method

.method public isPoolable()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public isWalkable()Z
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricObject;->mItem:Lcom/dchoc/idead/items/Item;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/Item;->isWalkable()Z

    move-result v0

    return v0
.end method

.method public logicUpdate(I)I
    .locals 3

    const/4 v2, 0x0

    iget v0, p0, Lcom/dchoc/idead/isometric/IsometricObject;->mFixTimer:I

    add-int/2addr v0, p1

    iput v0, p0, Lcom/dchoc/idead/isometric/IsometricObject;->mFixTimer:I

    iget-boolean v0, p0, Lcom/dchoc/idead/isometric/IsometricObject;->mFixing:Z

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/dchoc/idead/isometric/IsometricObject;->mFixTimer:I

    sget-object v1, Lcom/dchoc/idead/isometric/IsometricObject;->smFixAnimation:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/SpriteObject;->getAnimationLength()I

    move-result v1

    if-le v0, v1, :cond_0

    iput-boolean v2, p0, Lcom/dchoc/idead/isometric/IsometricObject;->mFixing:Z

    :cond_0
    invoke-virtual {p0, p1}, Lcom/dchoc/idead/isometric/IsometricObject;->updateAnimations(I)V

    iget v0, p0, Lcom/dchoc/idead/isometric/IsometricObject;->mHighlightState:I

    packed-switch v0, :pswitch_data_0

    :cond_1
    :goto_0
    return v2

    :pswitch_0
    iget v0, p0, Lcom/dchoc/idead/isometric/IsometricObject;->mHighlightTimer:I

    sub-int/2addr v0, p1

    iput v0, p0, Lcom/dchoc/idead/isometric/IsometricObject;->mHighlightTimer:I

    iget v0, p0, Lcom/dchoc/idead/isometric/IsometricObject;->mHighlightTimer:I

    if-gtz v0, :cond_1

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/isometric/IsometricObject;->changeHighlightState(I)V

    goto :goto_0

    :pswitch_1
    iget v0, p0, Lcom/dchoc/idead/isometric/IsometricObject;->mHighlightTimer:I

    sub-int/2addr v0, p1

    iput v0, p0, Lcom/dchoc/idead/isometric/IsometricObject;->mHighlightTimer:I

    iget v0, p0, Lcom/dchoc/idead/isometric/IsometricObject;->mHighlightTimer:I

    if-gtz v0, :cond_1

    const/4 v0, -0x1

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/isometric/IsometricObject;->changeHighlightState(I)V

    goto :goto_0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method public remove()V
    .locals 8

    const/4 v1, 0x0

    invoke-virtual {p0}, Lcom/dchoc/idead/isometric/IsometricObject;->getTileSizeX()I

    move-result v3

    invoke-virtual {p0}, Lcom/dchoc/idead/isometric/IsometricObject;->getTileSizeY()I

    move-result v4

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricObject;->mTile:Lcom/dchoc/idead/isometric/IsometricTile;

    if-eqz v0, :cond_2

    move v2, v1

    :goto_0
    if-ge v2, v3, :cond_2

    move v0, v1

    :goto_1
    if-ge v0, v4, :cond_1

    iget-object v5, p0, Lcom/dchoc/idead/isometric/IsometricObject;->mScene:Lcom/dchoc/idead/isometric/IsometricScene;

    iget-object v6, p0, Lcom/dchoc/idead/isometric/IsometricObject;->mTile:Lcom/dchoc/idead/isometric/IsometricTile;

    invoke-virtual {v6}, Lcom/dchoc/idead/isometric/IsometricTile;->getColumn()I

    move-result v6

    add-int/2addr v6, v2

    iget-object v7, p0, Lcom/dchoc/idead/isometric/IsometricObject;->mTile:Lcom/dchoc/idead/isometric/IsometricTile;

    invoke-virtual {v7}, Lcom/dchoc/idead/isometric/IsometricTile;->getRow()I

    move-result v7

    sub-int/2addr v7, v0

    invoke-virtual {v5, v6, v7}, Lcom/dchoc/idead/isometric/IsometricScene;->getTile(II)Lcom/dchoc/idead/isometric/IsometricTile;

    move-result-object v5

    if-eqz v5, :cond_0

    invoke-virtual {v5, p0}, Lcom/dchoc/idead/isometric/IsometricTile;->removeObject(Lcom/dchoc/idead/isometric/IsometricObject;)V

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_1
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_0

    :cond_2
    return-void
.end method

.method public setAlerted(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/dchoc/idead/isometric/IsometricObject;->mAlerted:Z

    return-void
.end method

.method public setDrawId(S)V
    .locals 0

    iput-short p1, p0, Lcom/dchoc/idead/isometric/IsometricObject;->mDrawId:S

    return-void
.end method

.method public setHiddenId(S)V
    .locals 0

    iput-short p1, p0, Lcom/dchoc/idead/isometric/IsometricObject;->mHiddenId:S

    return-void
.end method

.method public setHighlighted(Z)V
    .locals 1

    iput-boolean p1, p0, Lcom/dchoc/idead/isometric/IsometricObject;->mHighlighted:Z

    const v0, -0x7f7f80

    iput v0, p0, Lcom/dchoc/idead/isometric/IsometricObject;->mHighlightColor:I

    return-void
.end method

.method public setHighlighted(ZI)V
    .locals 0

    iput-boolean p1, p0, Lcom/dchoc/idead/isometric/IsometricObject;->mHighlighted:Z

    iput p2, p0, Lcom/dchoc/idead/isometric/IsometricObject;->mHighlightColor:I

    return-void
.end method

.method public setID(I)V
    .locals 0

    iput p1, p0, Lcom/dchoc/idead/isometric/IsometricObject;->mID:I

    return-void
.end method

.method public setItem(Lcom/dchoc/idead/items/Item;)V
    .locals 0

    iput-object p1, p0, Lcom/dchoc/idead/isometric/IsometricObject;->mItem:Lcom/dchoc/idead/items/Item;

    return-void
.end method

.method public setNode(Lcom/dchoc/collection/QuadtreeNode;I)V
    .locals 0

    iput-object p1, p0, Lcom/dchoc/idead/isometric/IsometricObject;->mNode:Lcom/dchoc/collection/QuadtreeNode;

    iput p2, p0, Lcom/dchoc/idead/isometric/IsometricObject;->mIndex:I

    return-void
.end method

.method public setPosition(FF)V
    .locals 3

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricObject;->mPosition:Lcom/dchoc/math/Vec2;

    invoke-virtual {v0}, Lcom/dchoc/math/Vec2;->getX()F

    move-result v0

    cmpl-float v0, p1, v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricObject;->mPosition:Lcom/dchoc/math/Vec2;

    invoke-virtual {v0}, Lcom/dchoc/math/Vec2;->getY()F

    move-result v0

    cmpl-float v0, p2, v0

    if-eqz v0, :cond_3

    :cond_0
    const/4 v0, 0x1

    :goto_0
    iget-object v1, p0, Lcom/dchoc/idead/isometric/IsometricObject;->mPosition:Lcom/dchoc/math/Vec2;

    invoke-virtual {v1, p1, p2}, Lcom/dchoc/math/Vec2;->set(FF)V

    iget-object v1, p0, Lcom/dchoc/idead/isometric/IsometricObject;->mScene:Lcom/dchoc/idead/isometric/IsometricScene;

    invoke-virtual {v1, p1, p2}, Lcom/dchoc/idead/isometric/IsometricScene;->getTileAt(FF)Lcom/dchoc/idead/isometric/IsometricTile;

    move-result-object v1

    iget-object v2, p0, Lcom/dchoc/idead/isometric/IsometricObject;->mTile:Lcom/dchoc/idead/isometric/IsometricTile;

    if-eq v1, v2, :cond_1

    invoke-virtual {p0, v1}, Lcom/dchoc/idead/isometric/IsometricObject;->changeTile(Lcom/dchoc/idead/isometric/IsometricTile;)V

    :cond_1
    iget-object v1, p0, Lcom/dchoc/idead/isometric/IsometricObject;->mToScreen:Lcom/dchoc/math/Vec2;

    invoke-virtual {v1, p1, p2}, Lcom/dchoc/math/Vec2;->set(FF)V

    iget-object v1, p0, Lcom/dchoc/idead/isometric/IsometricObject;->mToScreen:Lcom/dchoc/math/Vec2;

    invoke-static {v1}, Lcom/dchoc/idead/Transform;->toScreen(Lcom/dchoc/math/Vec2;)V

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricObject;->mScene:Lcom/dchoc/idead/isometric/IsometricScene;

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricScene;->getObjectsTree()Lcom/dchoc/collection/Quadtree;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/dchoc/collection/Quadtree;->update(Lcom/dchoc/collection/QuadtreeObject;)V

    :cond_2
    return-void

    :cond_3
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public setRewardItem(Lcom/dchoc/idead/items/Item;)V
    .locals 0

    iput-object p1, p0, Lcom/dchoc/idead/isometric/IsometricObject;->mRewardItem:Lcom/dchoc/idead/items/Item;

    return-void
.end method

.method public setVisibleId(S)V
    .locals 0

    iput-short p1, p0, Lcom/dchoc/idead/isometric/IsometricObject;->mVisibleId:S

    return-void
.end method

.method protected showHealthBar()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method protected showTooltip(Z)Z
    .locals 1

    if-eqz p1, :cond_0

    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x1

    goto :goto_0
.end method

.method public touchEventOccured(Lcom/dchoc/idead/touch/TouchEvent;)V
    .locals 0

    return-void
.end method

.method protected updateAnimations(I)V
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricObject;->mAnimations:Lcom/dchoc/idead/animation/Animations;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricObject;->mAnimations:Lcom/dchoc/idead/animation/Animations;

    invoke-virtual {v0, p1}, Lcom/dchoc/idead/animation/Animations;->logicUpdate(I)I

    :cond_0
    return-void
.end method
